From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-voc: init at 1.1.0
Date: Thu, 08 Jan 2026 20:44:53 +0000
Message-ID: <376541.rc2673840534@nixpkgs.nixlore.dev>
In-Reply-To: <376541.rc2673829446@nixpkgs.nixlore.dev>
References: <376541@nixpkgs.nixlore.dev> <376541.rc2673829446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376541#discussion_r2673840534
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    owner = "FigBug";
> +    repo = "Voc";
> +    tag = "v${version}";
> +    hash = "sha256-aGlazHjZrO5r8OhL7wkMEIDnOW4gXcSZgqzNS+iZ12M=";
> +    fetchSubmodules = true;
> +    preFetch = ''
> +      # can't clone using ssh
> +      # https://github.com/jg-rp/python-jsonpath/pull/122

i left it in on accident sorry
