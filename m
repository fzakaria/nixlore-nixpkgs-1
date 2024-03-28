From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 12:35:14 +0000
Message-ID: <296679.rc1542882806@nixpkgs.nixlore.dev>
In-Reply-To: <296679.rc1542666399@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.rc1542666399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1542882806
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +      port = lib.mkOption {
> +        type = types.port;
> +        default = 9200;
> +        description = "Web interface port.";
> +      };
> +
> +      domain = lib.mkOption {

done
