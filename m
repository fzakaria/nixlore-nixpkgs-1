From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Sun, 24 Mar 2024 19:22:20 +0000
Message-ID: <291897.c2016913378@nixpkgs.nixlore.dev>
In-Reply-To: <291897@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#issuecomment-2016913378
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg was failing because it was using an outdated nix version. Lets see if the rebase to the current master fixed it or if further action is required.
