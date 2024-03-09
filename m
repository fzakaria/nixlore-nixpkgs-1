From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sat, 09 Mar 2024 09:01:28 +0000
Message-ID: <292993.rc1518539285@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518385163@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518385163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518539285
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -277,7 +277,7 @@ self: super: {
>  Here's a recipe on how to override a particular plugin through an overlay:
>  ```
>  self: super: {
> -  postgresql_15 = super.postgresql_15.override { this = self.postgresql_15; } // {
> +  postgresql_15 = super.postgresql_15.override {} // {

Right. Removed!
