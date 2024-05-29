From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 29 May 2024 08:56:33 +0000
Message-ID: <314440.rc1618493064@nixpkgs.nixlore.dev>
In-Reply-To: <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1618493064
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
> @@ -0,0 +1,187 @@
> [...]
> +        privateKeyFile = pkgs.writeText "id_ed25519" ''
> +          -----BEGIN OPENSSH PRIVATE KEY-----
> +          b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
> +          QyNTUxOQAAACCk95gwwCfu2ezgoPOHsATixXUqvm7k2mfNx6t3lBf71gAAAJDAzemhwM3p
> +          oQAAAAtzc2gtZWQyNTUxOQAAACCk95gwwCfu2ezgoPOHsATixXUqvm7k2mfNx6t3lBf71g
> +          AAAECMhq3OzhskoKMnQ6nMExCcRIxchCHX75shzdy0qfJcUaT3mDDAJ+7Z7OCg84ewBOLF
> +          dSq+buTaZ83Hq3eUF/vWAAAAB3JhZGljbGUBAgMEBQY=
> +          -----END OPENSSH PRIVATE KEY-----

Instead of checking in a keypair to Nixpkgs, maybe reuse one?

 - https://github.com/NixOS/nixpkgs/blob/f478e1cb40ff17ef02ab22f45e0512868b0c86c6/nixos/tests/ssh-keys.nix
 - https://github.com/NixOS/nixpkgs/tree/f478e1cb40ff17ef02ab22f45e0512868b0c86c6/nixos/modules/profiles/keys
