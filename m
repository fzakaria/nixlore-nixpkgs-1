From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clashtui: init at 0.2.3
Date: Sun, 02 Feb 2025 00:55:34 +0000
Message-ID: <378672.rc1938374849@nixpkgs.nixlore.dev>
In-Reply-To: <378672.patch.298768e82da9@nixpkgs.nixlore.dev>
References: <378672@nixpkgs.nixlore.dev> <378672.patch.298768e82da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378672#discussion_r1938374849
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clashtui/package.nix b/pkgs/by-name/cl/clashtui/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Mihomo (Clash.Meta) TUI Client";
> +    homepage = "https://github.com/JohanChane/clashtui";

add a changelog if available
