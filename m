From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-gotify-bridge: init at 2.3.2
Date: Thu, 30 Jan 2025 23:12:29 +0000
Message-ID: <378055.rc1936424087@nixpkgs.nixlore.dev>
In-Reply-To: <378055.patch.6ff535311243@nixpkgs.nixlore.dev>
References: <378055@nixpkgs.nixlore.dev> <378055.patch.6ff535311243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378055#discussion_r1936424087
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix b/pkgs/by-name/al/alertmanager-gotify-bridge/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +let
> +  src = fetchFromGitHub {
> +    owner = "DRuggeri";
> +    repo = "alertmanager_gotify_bridge";
> +    rev = "v${version}";

`tag = ...`
