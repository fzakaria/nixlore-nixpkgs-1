From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copybara: init at 20250501
Date: Fri, 04 Jul 2025 05:14:05 +0000
Message-ID: <422226.rc2184433617@nixpkgs.nixlore.dev>
In-Reply-To: <422226.patch.745ca03c2dd9@nixpkgs.nixlore.dev>
References: <422226@nixpkgs.nixlore.dev> <422226.patch.745ca03c2dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422226#discussion_r2184433617
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/google/copybara/releases/download/v20250501/copybara_deploy.jar";
> +    hash = "sha256-a6ONq8mvSCLEAhdGdOCQWxnsflphZBkRt9K/U/ZF7IA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    jdk21

Also not necessary, Java isn't executed in build (which is what this attr is for)
