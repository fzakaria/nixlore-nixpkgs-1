From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.64.0
Date: Tue, 26 May 2026 05:13:09 +0000
Message-ID: <385535.c4540337982@nixpkgs.nixlore.dev>
In-Reply-To: <385535@nixpkgs.nixlore.dev>
References: <385535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385535#issuecomment-4540337982
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also part of https://github.com/NixOS/nixpkgs/issues/296939
>
> Localization now works.
> Tested in configuration.nix with:
> ```nix
> nixpkgs.overlays = [
>   (self: super: {
>     pkgsLocal = import /home/nixpkgs {
>       inherit (super.stdenv) system;
>     };
>     losslesscut = self.pkgsLocal.losslesscut;
>   })
> ];
> 
> systemPackages = with pkgs; [ losslesscut ];
> ```
Could you base your change on top of PR #519226? The latter is merged to the `master` branch.
