From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-variables: init at 0.2.4
Date: Tue, 12 Nov 2024 02:16:45 +0000
Message-ID: <355106.rc1837392558@nixpkgs.nixlore.dev>
In-Reply-To: <355106.rc1836759204@nixpkgs.nixlore.dev>
References: <355106@nixpkgs.nixlore.dev> <355106.rc1836759204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355106#discussion_r1837392558
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-variables/package.nix b/pkgs/by-name/md/mdbook-variables/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "mdBook preprocessor to replace values with env variables.";

Can skip first uppercase because mdBook is a project name
