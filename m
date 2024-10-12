From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebangs` fails for paths located in `/nix/store` on sandboxed Darwin
Date: Sat, 12 Oct 2024 15:42:08 +0000
Message-ID: <343576.c2408605309@nixpkgs.nixlore.dev>
In-Reply-To: <343576@nixpkgs.nixlore.dev>
References: <343576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343576#issuecomment-2408605309
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the nixpkgs reference manual on mkDerivation-- and the fixup phase where autoPatchElf and patchSheBangs occurs after the files have been installed in the store. I think this means that the code samples listed here should work. 

This is all to say I'm not sure why you'd be having a problem with either the code listings or the example you provide. I'm on Linux (sandbox enabled), but your flake example works just fine there (when adjusted for x86_64-linux).
