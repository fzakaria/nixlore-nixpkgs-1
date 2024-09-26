From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 26 Sep 2024 21:53:07 +0000
Message-ID: <344300.rc1777771599@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1777771599
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,276 @@
> [...]
> +
> +As a last step you should confirm that your previous library works
> +and shows up on the Web UI. You should also observe Immich's logs
> +closely for any missing file paths until you are confident that
> +everything works.
> +
> +You may tear down your previous Docker Compose deployment once you are
> +confident.

This feels a bit repetitive
```suggestion
closely for any missing file paths.

You may tear down your previous Docker Compose deployment once you are
confident everything works and no loss of data occurred.
```
