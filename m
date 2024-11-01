From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.apps.files_mindmap: init at 0.0.30
Date: Fri, 01 Nov 2024 17:20:46 +0000
Message-ID: <350493.rc1826093769@nixpkgs.nixlore.dev>
In-Reply-To: <350493.rc1811541929@nixpkgs.nixlore.dev>
References: <350493@nixpkgs.nixlore.dev> <350493.rc1811541929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350493#discussion_r1826093769
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
> @@ -8,6 +8,7 @@
>  , "end_to_end_encryption": "agpl3Plus"
>  , "files_texteditor": "agpl3Plus"
>  , "files_markdown": "agpl3Plus"
> +, "files_mindmap": "agpl3Only"

I opened an upstream issue about this https://github.com/ACTom/files_mindmap/issues/205

And changed it to AGPL3Plus for now
