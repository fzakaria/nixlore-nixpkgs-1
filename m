From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neocities-cli: init at 0.0.18
Date: Thu, 22 Feb 2024 14:18:20 +0000
Message-ID: <290514.rc1499318623@nixpkgs.nixlore.dev>
In-Reply-To: <290514.patch.c22626adf93a@nixpkgs.nixlore.dev>
References: <290514@nixpkgs.nixlore.dev> <290514.patch.c22626adf93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290514#discussion_r1499318623
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neocities-cli/package.nix b/pkgs/by-name/ne/neocities-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/bin
> +    cp ${ttBundlerApp}/bin/${name} $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "neocities";
> +    homepage = "https://github.com/neocities/neocities-ruby";
> +    mainProgram = "neocities";

what about using `mainProgram = name`?
