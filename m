From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebangs` fails for paths located in `/nix/store` on sandboxed Darwin
Date: Tue, 24 Sep 2024 19:39:37 +0000
Message-ID: <343576.c2372223809@nixpkgs.nixlore.dev>
In-Reply-To: <343576@nixpkgs.nixlore.dev>
References: <343576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343576#issuecomment-2372223809
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patchSheBangs is generally run prior to copying the build artifacts to the nix store. Not sure what's going on in the code from the genStubScripts but it looks bugged to me.
