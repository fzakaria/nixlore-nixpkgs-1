From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Sun, 10 Nov 2024 13:22:04 +0000
Message-ID: <354978.rc1835695038@nixpkgs.nixlore.dev>
In-Reply-To: <354978.rc1835680600@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev> <354978.rc1835680600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#discussion_r1835695038
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel-agent/package.nix b/pkgs/by-name/be/beszel-agent/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  repo = fetchFromGitHub {
> +    owner = "henrygd";
> +    repo = "beszel";
> +    rev = "v${version}";
> +    hash = "sha256-BGwCfWDgLbcyF9yHlTlvbGKQ11HfO+VKcPt83htUDxA=";
> +  };
> +
> +  src = "${repo}/beszel";

Looks better, Will do.

Besides coding style, I'm curious to know this has any practical impact... do you happen to know?
