From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 26 Sep 2024 08:36:41 +0000
Message-ID: <344300.rc1776631513@nixpkgs.nixlore.dev>
In-Reply-To: <344300.rc1774148445@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.rc1774148445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1776631513
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,265 @@
> [...]
> +importing database dumps that contain its units.
> +(See [this StackOverflow comment](https://stackoverflow.com/questions/49702964/postgres-import-to-rds-could-not-execute-query-error-type-earth-does-not-ex#comment86441215_49702964))
> +To work around this issue, we can adjust the `search_path` variable
> +in the database dump. This variable is set within the first 20
> +lines of your database dump, so you can just open up your database
> +dump in your preferred text editor and apply the following changes:
> +
> +```diff

Even if it isn't, I don't know of a better format.
