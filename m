From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wrapGAppsHook3: rename from wrapGAppsHook
Date: Fri, 26 Apr 2024 22:35:25 +0000
Message-ID: <307077.rc1581589914@nixpkgs.nixlore.dev>
In-Reply-To: <307077.rc1581576936@nixpkgs.nixlore.dev>
References: <307077@nixpkgs.nixlore.dev> <307077.rc1581576936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307077#discussion_r1581589914
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -62,7 +62,7 @@ Allow linking arbitrary place in the text (e.g. individual list items, sentences
>  They are defined using a hybrid of the link syntax with the attributes syntax known from headings, called [bracketed spans](https://github.com/jgm/commonmark-hs/blob/master/commonmark-extensions/test/bracketed_spans.md):
>  
>  ```markdown
> -- []{#ssec-gnome-hooks-glib} `glib` setup hook will populate `GSETTINGS_SCHEMAS_PATH` and then `wrapGAppsHook` will prepend it to `XDG_DATA_DIRS`.
> +- []{#ssec-gnome-hooks-glib} `glib` setup hook will populate `GSETTINGS_SCHEMAS_PATH` and then `wrapGApps*` hook will prepend it to `XDG_DATA_DIRS`.

After 24.05 sounds good to me too.

Maybe we could use a different naming pattern so all 3 match `wrapGApps*Hook`. This might just be meaningless bikeshedding.
