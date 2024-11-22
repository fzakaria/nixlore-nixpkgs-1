From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: check config, more tests & update desc
Date: Fri, 22 Nov 2024 16:23:45 +0000
Message-ID: <353950.rc1854220428@nixpkgs.nixlore.dev>
In-Reply-To: <353950.patch.ad06fc936dd5@nixpkgs.nixlore.dev>
References: <353950@nixpkgs.nixlore.dev> <353950.patch.ad06fc936dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353950#discussion_r1854220428
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/victoriametrics/vmalert.nix b/nixos/tests/victoriametrics/vmalert.nix
> @@ -0,0 +1,179 @@
> [...]
> +      )
> +
> +      logger.log(logger.succeed("systemd-analyze security alertmanager-webhook-logger.service | grep -v '✓'"))
> +
> +      alertmanager.log(alertmanager.succeed("systemd-analyze security alertmanager.service | grep -v '✓'"))
> +    '';
> +  }
> +)

Nice work, thanks a lot! :heart:
