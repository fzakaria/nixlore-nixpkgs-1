From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 24 Sep 2025 16:07:30 +0000
Message-ID: <388939.rc2376313058@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373145149@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373145149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2376313058
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,537 @@
> [...]
> +            smtp_hostname = mkOption {
> +              type = types.str;
> +              default = cfg.domain;
> +              defaultText = literalExpression "config.${opt.domain}";
> +              description = "The hostname that the Postal SMTP server runs on";
> +            };
> +
> +            signing_key_path = mkOption {

Done here: https://github.com/NixOS/nixpkgs/pull/388939/commits/478bb0e96e5752251e960c41885981d1199c41c9
