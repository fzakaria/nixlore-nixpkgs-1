From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mitmproxy: 11.0.2 -> 11.1.3; python3Packages.mitmproxy-rs: 0.10.7 -> 0.11.5; python3Packages.mitmproxy-linux: init at 0.11.5
Date: Wed, 15 Jan 2025 15:56:14 +0000
Message-ID: <373425.rc1916916682@nixpkgs.nixlore.dev>
In-Reply-To: <373425.patch.a73201e9724d@nixpkgs.nixlore.dev>
References: <373425@nixpkgs.nixlore.dev> <373425.patch.a73201e9724d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373425#discussion_r1916916682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-linux/default.nix b/pkgs/development/python-modules/mitmproxy-linux/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "mitmproxy-linux";
> +  version = "0.11.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mitmproxy";
> +    repo = "mitmproxy_rs";
> +    rev = "v${version}";

We should use tag here
