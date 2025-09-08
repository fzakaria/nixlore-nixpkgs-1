From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 18:13:40 +0000
Message-ID: <406847.rc2330987308@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330868693@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330868693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330987308
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
> @@ -0,0 +1,362 @@
> [...]
> +        default = defaultUser;
> +        description = "User under which museum runs.";
> +      };
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = defaultGroup;
> +        description = "Group under which museum runs.";

But also a simple thing to add, and good information. So I'll do that
