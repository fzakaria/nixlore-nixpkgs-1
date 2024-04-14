From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Sun, 14 Apr 2024 15:02:53 +0000
Message-ID: <303758.rc1564765882@nixpkgs.nixlore.dev>
In-Reply-To: <303758.rc1564502844@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.rc1564502844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1564765882
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +, libidn2
> +, graphviz
> +, icu
> +, p11-kit
> +, pcre2
> +, libxslt
> +, libtasn1
> +, postgresql_16

Okay, so please use the normal `postgresql` attribute, users can overwrite it themselves if they prefer to use a newer database!
