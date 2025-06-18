From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: Blank plater view with OpenGL error 1286
Date: Wed, 18 Jun 2025 06:20:56 +0000
Message-ID: <415703.c2982840792@nixpkgs.nixlore.dev>
In-Reply-To: <415703@nixpkgs.nixlore.dev>
References: <415703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415703#issuecomment-2982840792
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(you had the overlay, so i expect this to work. the patch does not apply on 2.9.0, and testing it on the bad 2.9.1 PR would be silly - so you probably already ran this on a good base. I just can't seem to find b3cd5adf5068 in nixpkgs which was listed as base in your diff, so i want that extra confirmation before calling this fixed and having to reopen *again*)
