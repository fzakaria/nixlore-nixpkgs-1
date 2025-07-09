From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somo: init at 1.1.0
Date: Wed, 09 Jul 2025 13:41:50 +0000
Message-ID: <423741.rc2195072213@nixpkgs.nixlore.dev>
In-Reply-To: <423741.rc2194995706@nixpkgs.nixlore.dev>
References: <423741@nixpkgs.nixlore.dev> <423741.rc2194995706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423741#discussion_r2195072213
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somo/package.nix b/pkgs/by-name/so/somo/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --fish <("$out/bin/somo" generate-completions fish)
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/somo";

Can I keep the current style if both styles are acceptable? My motivation is https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1958238694.
