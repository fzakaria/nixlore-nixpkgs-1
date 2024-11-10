From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Sun, 10 Nov 2024 12:21:40 +0000
Message-ID: <354978.rc1835680600@nixpkgs.nixlore.dev>
In-Reply-To: <354978.patch.6bb1f1685061@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev> <354978.patch.6bb1f1685061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#discussion_r1835680600
X-GitHub-Login: Bot-wxt1221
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

Use sourceRoot.
