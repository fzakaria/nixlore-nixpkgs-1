From: "andar1an" <andar1an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] update etcher version - will update to electron v25
Date: Fri, 15 Dec 2023 15:34:01 +0000
Message-ID: <274476.c1858070661@nixpkgs.nixlore.dev>
In-Reply-To: <274476@nixpkgs.nixlore.dev>
References: <274476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274476#issuecomment-1858070661
X-GitHub-Login: andar1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For contributions to nixpkgs, you can find some instructions in [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package). Specifically, for building etcher, you'll need to run this from the root of the nixpkgs source tree:
> 
> ```shell
> $ NIXPKGS_ALLOW_INSECURE=1 nix-build -A etcher
> ```
> 
> `NIXPKGS_ALLOW_INSECURE=1` is something that will be prompted when running `nix-build -A etcher`, since both Electron 19 and 25 are marked as insecure in nixpkgs.

Oh no, I was hoping going to 25 would remove that security prompt. Thank you for this, I am doing now. I now see latest electron is v28.
