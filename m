From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages.whiteboard: init at 1.0.4; nextcloudPackages: update
Date: Tue, 24 Sep 2024 12:04:11 +0000
Message-ID: <342773.rc1773207683@nixpkgs.nixlore.dev>
In-Reply-To: <342773.patch.678583ed3939@nixpkgs.nixlore.dev>
References: <342773@nixpkgs.nixlore.dev> <342773.patch.678583ed3939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342773#discussion_r1773207683
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
> @@ -37,4 +37,5 @@
>  , "unsplash": "agpl3Only"
>  , "user_oidc": "agpl3Plus"
>  , "user_saml": "agpl3Plus"
> +, "whiteboard": "agpl3Only"

```suggestion
, "whiteboard": "agpl3Plus"
```
https://github.com/nextcloud/whiteboard/blob/main/package.json#L4
