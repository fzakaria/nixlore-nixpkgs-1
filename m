From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish75: init at 7.5.0
Date: Fri, 03 May 2024 12:46:25 +0000
Message-ID: <308604.rc1589153546@nixpkgs.nixlore.dev>
In-Reply-To: <308604.patch.5ea230c8fd17@nixpkgs.nixlore.dev>
References: <308604@nixpkgs.nixlore.dev> <308604.patch.5ea230c8fd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308604#discussion_r1589153546
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -61,4 +61,9 @@ in
>      version = "7.4.3";
>      hash = "sha256-655DUH+Dbu8uMoAtRt08+S7KPVR7pLZA/aWbQHzbG4g=";
>    };
> +  # EOL 2025-03-15

Should there be a release note stating that varnish74 will be EOL in early 2025?
