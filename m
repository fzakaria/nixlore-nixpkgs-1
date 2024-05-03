From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish75: init at 7.5.0
Date: Fri, 03 May 2024 12:49:32 +0000
Message-ID: <308604.rc1589156809@nixpkgs.nixlore.dev>
In-Reply-To: <308604.rc1589153546@nixpkgs.nixlore.dev>
References: <308604@nixpkgs.nixlore.dev> <308604.rc1589153546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308604#discussion_r1589156809
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -61,4 +61,9 @@ in
>      version = "7.4.3";
>      hash = "sha256-655DUH+Dbu8uMoAtRt08+S7KPVR7pLZA/aWbQHzbG4g=";
>    };
> +  # EOL 2025-03-15

Not sure what you mean? Varnish 7.5.x is expected to EOL at the date specified in the comment.

The date for Varnish 7.4.x specified L60 (2024-09-15) is also correct.
