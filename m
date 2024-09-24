From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Tue, 24 Sep 2024 08:53:28 +0000
Message-ID: <343919.rc1772937315@nixpkgs.nixlore.dev>
In-Reply-To: <343919.rc1771828927@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.rc1771828927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1772937315
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  version = "6.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "GenericMappingTools";
> +    repo = "gmt";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-KKIYhljCtk9t9CuvTLsSGvUkUwazWTm9ymBB3wLwSoI=";
> +  };

@siriobalmelli Thanks for your help!
