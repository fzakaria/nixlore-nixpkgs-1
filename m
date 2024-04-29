From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: init at 1.0.0
Date: Mon, 29 Apr 2024 11:44:24 +0000
Message-ID: <306048.rc1582934702@nixpkgs.nixlore.dev>
In-Reply-To: <306048.rc1576056933@nixpkgs.nixlore.dev>
References: <306048@nixpkgs.nixlore.dev> <306048.rc1576056933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306048#discussion_r1582934702
X-GitHub-Login: flokli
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

I see, I cherry-picked it into my nixpkgs' tree and might not have had that rename. It does build now, thanks!
