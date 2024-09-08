From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 08 Sep 2024 23:26:47 +0000
Message-ID: <330708.rc1749393664@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1694345869@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1694345869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1749393664
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,1638 @@
> [...]
> +
> +        user_name = lib.mkOption {
> +          type = lib.types.str;
> +          default = "";
> +          description = ''LanguageTool or Duden account username for premium usage.'';
> +        };
> +
> +        api_key = lib.mkOption {

I'm not aware if it's possible. Anyways, I've removed all of these options in favor of RFC42-style configuration.
