From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Thu, 27 Jun 2024 13:42:04 +0000
Message-ID: <322521.c2194723870@nixpkgs.nixlore.dev>
In-Reply-To: <322521@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#issuecomment-2194723870
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry; I see that the Utopia case has already been corrected. The interpretation of the Lucida licence is still incorrect, however:

> Users and possessors of this source code are hereby granted a nonexclusive, royalty-free copyright and design patent license to use this code in individual and commercial software. A royalty-free, nonexclusive trademark license to refer to the code and output as "OPEN LOOK" compatible is available from AT&T if, and only if, the appearance of the icons or glyphs is not changed in any manner except as absolutely necessary to accommodate the standard resolution of the screen or other output device, the code and output is not changed except as authorized herein, and the code and output is validated by AT&T. Bigelow & Holmes is the owner of the Lucida (R) trademark for the fonts and bit-mapped images associated with the materials on this tape. Users are granted a royalty-free, nonexclusive license to use the trademark only to identify the fonts and bit-mapped images if, and only if, the fonts and bit-mapped images are not modified in any way by the user.

Modifications are only restricted for use of the OPEN LOOK and Lucida trademark licences. I don’t know if those trademarks are even still valid, but it’s not relevant to the *copyright* licence that determines FOSS status. See also: Mozilla’s (historically quite stringent) restrictions on use of the Firefox trademark. The fact that the trademark licence follows a more blanket copyright grant, and includes additional conditions on modification, makes the intent to grant *copyright* permission for derivative works clear.

(Standard disclaimer: I am not a lawyer, etc.; however, my position is consistent with the lawyers working on SPDX/Fedora/Debian, and is in line with the way I have consistently seen such licences interpreted by lawyers working in FOSS.)
