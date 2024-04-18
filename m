From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lisp modules - removal of previous variants
Date: Thu, 18 Apr 2024 21:52:55 +0000
Message-ID: <304656.c2065386138@nixpkgs.nixlore.dev>
In-Reply-To: <304656@nixpkgs.nixlore.dev>
References: <304656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304656#issuecomment-2065386138
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think 3 is pointless because a throw for 2 — in aliases.nix where only renamings and removals live — is cheap. Well, technically a proper implementation of 2 does remove all the relevant code from all-packages.nix anyway…
