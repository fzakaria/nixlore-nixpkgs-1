From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Mon, 31 Mar 2025 16:59:56 +0000
Message-ID: <385587.rc2021407182@nixpkgs.nixlore.dev>
In-Reply-To: <385587.rc2017093669@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.rc2017093669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r2021407182
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/strfry.nix b/nixos/modules/services/web-apps/strfry.nix
> @@ -0,0 +1,162 @@
> [...]
> +      maxNumTags = 2000;
> +      maxTagValSize = 1024;
> +    };
> +
> +    relay = {
> +      bind = "127.0.0.1";
> +      port = 7777;
> +      nofiles = 1000000;

Why not just adjust the default? It's clearly not valid.
