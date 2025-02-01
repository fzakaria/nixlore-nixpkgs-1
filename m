From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prrte: fix to make multi-node openmpi jobs work out-of-the-box
Date: Sat, 01 Feb 2025 16:02:44 +0000
Message-ID: <377967.c2629007586@nixpkgs.nixlore.dev>
In-Reply-To: <377967@nixpkgs.nixlore.dev>
References: <377967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377967#issuecomment-2629007586
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow well done for the investigation! Do you think upstream would like to patch that `runtime/prte_mca_params.c` file to make it not silently fail, but fail in a slightly more communicative manner? If such a patch would have been applied, I would have preferred either of the alternatives considered.
