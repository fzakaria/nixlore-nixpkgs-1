From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 08 Sep 2024 23:23:19 +0000
Message-ID: <330708.rc1749392576@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1694345660@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1694345660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1749392576
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,1638 @@
> [...]
> +          toString x
> +        else if lib.isString x then
> +          lib.escapeXML x
> +        else
> +          throw "Unsupported type: ${builtins.toJSON x}";
> +    in
> +    # Example config file is taken from https://github.com/CollaboraOnline/online/blob/master/coolwsd.xml.in
> +    pkgs.writeText "coolwsd.xml" ''

Rehauled in the RFC42-style.
