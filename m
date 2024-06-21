From: "zmberber" <zmberber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: add oidc_login
Date: Fri, 21 Jun 2024 10:44:50 +0000
Message-ID: <316928.rc1648792978@nixpkgs.nixlore.dev>
In-Reply-To: <316928.rc1648763233@nixpkgs.nixlore.dev>
References: <316928@nixpkgs.nixlore.dev> <316928.rc1648763233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316928#discussion_r1648792978
X-GitHub-Login: zmberber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
> @@ -20,6 +20,7 @@
>  , "news": "agpl3Plus"
>  , "notes": "agpl3Plus"
>  , "notify_push": "agpl3Plus"
> +, "oidc_login": "agpl30only"

should i do another pull request to make the commits prettier?  instead of adding a commit just for a typo?
