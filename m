From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Thu, 10 Jul 2025 12:02:36 +0000
Message-ID: <423945.rc2197529076@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2196570046@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2196570046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2197529076
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    shared-mime-info
> +    stdenv.cc
> +  ];
> +
> +  dependencies = [
> +    graphviz
> +    perl
> +    python3

[`regina-python`](https://raw.githubusercontent.com/regina-normal/regina/refs/heads/master/python/regina-python.in) requires both perl and python.
