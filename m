From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopass-jsonapi: add native messaging manifest
Date: Tue, 18 Feb 2025 11:33:55 +0000
Message-ID: <381123.rc1959563427@nixpkgs.nixlore.dev>
In-Reply-To: <381123.patch.07d57afa9f21@nixpkgs.nixlore.dev>
References: <381123@nixpkgs.nixlore.dev> <381123.patch.07d57afa9f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381123#discussion_r1959563427
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
> @@ -42,50 +87,28 @@ buildGoModule rec {
> [...]
> +      "firefox"
> +      "chrome"
> +      "chromium"
> +      "brave"
> +      "vivaldi"
> +      "iridium"
> +      "slimjet"
> +    ]}

Use `builtins.attrNames manifestPaths` to not manually copy this list of browsers.
