/*
* Copyright (c) 2026 Qualcomm Technologies, Inc. and/or its subsidiaries.
*
* SPDX-License-Identifier: BSD-3-Clause
*/

#include <arch.h>

	.macro SPR_OP spr, val, lsb, width
	MRS X0, \spr
	MOV X1, \val
	BFI X0, X1, \lsb, \width
	MSR \spr, X0
	.endm

// Helper macros for cpu core functions

	.macro ENABLE_EX_LD_STR_TO_NC_MEM
	SPR_OP ACTLR_EL3, #3, #0, #2
	.endm
