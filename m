From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpressPackages.plugins.wp-fail2ban-addon-contact-form-7: init at 2.0.0
Date: Wed, 04 Dec 2024 08:24:46 +0000
Message-ID: <332807.rc1868943541@nixpkgs.nixlore.dev>
In-Reply-To: <332807.patch.1833c5e32eb1@nixpkgs.nixlore.dev>
References: <332807@nixpkgs.nixlore.dev> <332807.patch.1833c5e32eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332807#discussion_r1868943541
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
> @@ -30,6 +30,7 @@
>  , "wordpress-seo": "gpl3Only"
>  , "worker": "gpl3Plus"
>  , "wp-change-email-sender": "gpl2Plus"
> +, "wp-fail2ban-addon-contact-form-7": "gpl3Plus"

By the way, you *will* get a merge conflict on this line if either PR gets merged.
