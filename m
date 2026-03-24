From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Tue, 24 Mar 2026 13:19:17 +0000
Message-ID: <473285.rc2981520866@nixpkgs.nixlore.dev>
In-Reply-To: <473285.rc2816576912@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.rc2816576912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r2981520866
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260324131917.XTp7-12ygAtAT5KLqKj90fQJyFaTs6GsDxHKDlziSaE@z>

> diff --git a/nixos/modules/services/web-apps/jelu.nix b/nixos/modules/services/web-apps/jelu.nix
> @@ -0,0 +1,188 @@
> [...]
> +      spring.datasource = {
> +        url = "jdbc:sqlite:${cfg.dataDir}/database/jelu.db";
> +        driver-class-name = "org.sqlite.JDBC";
> +        username = "jelu_user"; # Default from Jelu docs
> +        password = "mypass1234"; # Default from Jelu docs
> +      };
> +      spring.jpa.database-platform = "org.hibernate.community.dialect.SQLiteDialect";
> +    };

Not sure why this was marked as resolved.  @M0streng0 any comments?
