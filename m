From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: include extensions in postgresql upgrade script
Date: Tue, 25 Mar 2025 13:08:49 +0000
Message-ID: <392831.rc2012059137@nixpkgs.nixlore.dev>
In-Reply-To: <392831.patch.4867d68ec9e8@nixpkgs.nixlore.dev>
References: <392831@nixpkgs.nixlore.dev> <392831.patch.4867d68ec9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392831#discussion_r2012059137
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -207,15 +207,15 @@ For an upgrade, a script like this can be used to simplify the process:
>        export NEWBIN="${newPostgres}/bin"

At least for pg_anon you need the extensions here as well.
Though this was IIRC the case where you also need specify `shared_preload_libraries` yourself and this is maybe worth a mention and doesn't really need to be generalized here, does it?
