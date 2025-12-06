From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: add wopi setting
Date: Sat, 06 Dec 2025 08:58:36 +0000
Message-ID: <417590.rc2594669059@nixpkgs.nixlore.dev>
In-Reply-To: <417590.patch.9319694d2581@nixpkgs.nixlore.dev>
References: <417590@nixpkgs.nixlore.dev> <417590.patch.9319694d2581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417590#discussion_r2594669059
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
> @@ -80,6 +80,8 @@ in
>        default = "amqp://guest:guest@localhost:5672";
>        description = "The Rabbitmq in amqp URI style OnlyOffice should connect to.";
>      };
> +
> +    wopi = lib.mkEnableOption "Enable WOPI support";

would be nice to describe what WOPI is somewhat, but as https://helpcenter.onlyoffice.com/docs/installation/docs-developer-configuring.aspx#wopi_block doesn't have that either that's fine I suppose
