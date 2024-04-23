From: "claudiiii" <claudiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: init at 1.0.0
Date: Tue, 23 Apr 2024 11:34:43 +0000
Message-ID: <306048.rc1576099700@nixpkgs.nixlore.dev>
In-Reply-To: <306048.rc1576056933@nixpkgs.nixlore.dev>
References: <306048@nixpkgs.nixlore.dev> <306048.rc1576056933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306048#discussion_r1576099700
X-GitHub-Login: claudiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -0,0 +1,113 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchYarnDeps
> +, buildGoModule
> +, systemd
> +, yarn
> +, fixup-yarn-lock

Yeah I ran into this error too, seems to be a very recent change: https://github.com/NixOS/nixpkgs/pull/281902
