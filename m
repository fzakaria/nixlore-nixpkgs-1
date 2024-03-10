From: "BANanaD3V" <BANanaD3V@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloak-pt: init at 2.9.0
Date: Sun, 10 Mar 2024 18:21:45 +0000
Message-ID: <294662.rc1518924609@nixpkgs.nixlore.dev>
In-Reply-To: <294662.rc1518883014@nixpkgs.nixlore.dev>
References: <294662@nixpkgs.nixlore.dev> <294662.rc1518883014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294662#discussion_r1518924609
X-GitHub-Login: BANanaD3V
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloak-pt/package.nix b/pkgs/by-name/cl/cloak-pt/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +buildGoModule {
> +  pname = "Cloak";
> +  version = "2.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "BANanaD3V"; # Actual upstream (cbeuw) got a go.mod issue so we use this

Sure. We got some discussion going in the PR i sent to the upstream already.
