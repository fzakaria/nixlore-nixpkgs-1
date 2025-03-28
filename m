From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: include extensions in postgresql upgrade script
Date: Fri, 28 Mar 2025 09:32:32 +0000
Message-ID: <392831.rc2018238852@nixpkgs.nixlore.dev>
In-Reply-To: <392831.rc2012059137@nixpkgs.nixlore.dev>
References: <392831@nixpkgs.nixlore.dev> <392831.rc2012059137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392831#discussion_r2018238852
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -207,15 +207,15 @@ For an upgrade, a script like this can be used to simplify the process:
>        export NEWBIN="${newPostgres}/bin"

Oopsie, sorry and thanks for pointing this out! :see_no_evil:
