From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/onlyoffice: misc cleanup
Date: Fri, 04 Apr 2025 09:42:24 +0000
Message-ID: <395972.rc2028472895@nixpkgs.nixlore.dev>
In-Reply-To: <395972.patch.ed26b7b0c374@nixpkgs.nixlore.dev>
References: <395972@nixpkgs.nixlore.dev> <395972.patch.ed26b7b0c374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395972#discussion_r2028472895
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
> @@ -124,26 +124,23 @@ in
>              "~ ^(\\/[\\d]+\\.[\\d]+\\.[\\d]+[\\.|-][\\w]+)?\\/(document_editor_service_worker\\.js)$".extraConfig =
>                ''
>                  expires 365d;
> -                # gzip_static on;

I kept this comment to keep this code as similar to upstream's `/etc/nginx/includes/ds-docservice.conf` as possible, to make future diffs/updates easier. I'm OK with removing it, I suppose, though.
