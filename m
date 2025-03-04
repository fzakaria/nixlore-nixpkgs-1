From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Tue, 04 Mar 2025 21:28:40 +0000
Message-ID: <375846.rc1980259918@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc1979799462@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc1979799462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r1980259918
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,550 @@
> [...]
> +        default = 4440;
> +        description = "Port on which Rundeck will listen";
> +      };
> +
> +      serverUUID = lib.mkOption {
> +        type = lib.types.str;
> +        default = "";
> +        description = "UUID for the Rundeck server (automatically generated if not specified)";

Yes, this is in the case where we define it ourselves, otherwise it is automatic.
