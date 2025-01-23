From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pq-cli: init at 1.0.2-unstable-2024-07-15
Date: Thu, 23 Jan 2025 14:08:13 +0000
Message-ID: <374764.rc1927038479@nixpkgs.nixlore.dev>
In-Reply-To: <374764.rc1925695224@nixpkgs.nixlore.dev>
References: <374764@nixpkgs.nixlore.dev> <374764.rc1925695224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374764#discussion_r1927038479
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    urwid
> +    urwid-readline
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "urwid-readline"
> +  ];
> +

There a no test and there's no version argument
