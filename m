From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wg-netns: init at 2.3.4
Date: Mon, 11 Nov 2024 13:00:00 +0000
Message-ID: <338770.rc1836636701@nixpkgs.nixlore.dev>
In-Reply-To: <338770.patch.052ae3571bac@nixpkgs.nixlore.dev>
References: <338770@nixpkgs.nixlore.dev> <338770.patch.052ae3571bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338770#discussion_r1836636701
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-netns/package.nix b/pkgs/by-name/wg/wg-netns/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  fetchFromGitHub,
> +  python3,
> +  iproute2,
> +  wireguard-tools,
> +  socat,
> +  getent,
> +}:
> +python3.pkgs.buildPythonApplication rec {

I think python3Packages is preferred over python3.pkgs.
