From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Tue, 11 Mar 2025 11:07:10 +0000
Message-ID: <388953.rc1988993840@nixpkgs.nixlore.dev>
In-Reply-To: <388953.patch.75545814743d@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev> <388953.patch.75545814743d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#discussion_r1988993840
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/vhost-options.nix b/nixos/modules/services/web-servers/h2o/vhost-options.nix
> @@ -152,6 +152,24 @@ in
> [...]
>              };
>              recommendations = tlsRecommendationsOption;
> +            quic = mkOption {
> +              type = types.either types.bool types.attrs;
> +              default = false;
> +              description = ''
> +                Enables QUIC on the on the UDP port for TLS. An attrset can be
> +                provide for fine-turning QUIC behavior. See

can be provided
