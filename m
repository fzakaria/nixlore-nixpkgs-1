From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 08:28:02 +0000
Message-ID: <283768.rc1467348641@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.77e3a1e8bc14@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.77e3a1e8bc14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467348641
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netmaker-ui/package.nix b/pkgs/by-name/ne/netmaker-ui/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "netmaker-ui";
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };
> +  version = "unstable-2024-01-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "nazarewk";
> +    repo = "netmaker-ui-2";

Why are we using fork and not the official repository ?
