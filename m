From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dioxionary: init at 1.1.4
Date: Wed, 26 Mar 2025 06:20:17 +0000
Message-ID: <390260.rc2013463698@nixpkgs.nixlore.dev>
In-Reply-To: <390260.patch.a5c0bb2639b2@nixpkgs.nixlore.dev>
References: <390260@nixpkgs.nixlore.dev> <390260.patch.a5c0bb2639b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390260#discussion_r2013463698
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dioxionary/package.nix b/pkgs/by-name/di/dioxionary/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    installShellFiles
> +  ];
> +  buildInputs = [ openssl.dev ];
> +
> +  postInstall = ''

We should make it conditional, like

https://github.com/NixOS/nixpkgs/blob/9c213ed8beda030e6fbc43456ccba0a70b90077f/pkgs/by-name/fh/fh/package.nix#L44
