From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 24 Sep 2025 16:08:14 +0000
Message-ID: <388939.rc2376314845@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373152339@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373152339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2376314845
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,537 @@
> [...]
> +              type = types.str;
> +              default = "localhost";
> +              description = "The default bind address for the SMTP server health server to listen on";
> +            };
> +
> +            tls_enabled = mkOption {
> +              type = types.bool;
> +              default = false;

Done https://github.com/NixOS/nixpkgs/pull/388939/commits/e715f0a202443f916660293b02f0845b6362ed05
