From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre16: drop
Date: Thu, 29 May 2025 16:15:52 +0000
Message-ID: <406536.rc2114295901@nixpkgs.nixlore.dev>
In-Reply-To: <406536.patch.29240c495d8d@nixpkgs.nixlore.dev>
References: <406536@nixpkgs.nixlore.dev> <406536.patch.29240c495d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406536#discussion_r2114295901
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1476,6 +1476,7 @@ mapAliases {
>    partition-manager = makePlasma5Throw "partitionmanager"; # Added 2024-01-08
>    patchelfStable = patchelf; # Added 2024-01-25
>    paup = paup-cli; # Added 2024-09-11
> +  pcre16 = throw "'pcre16' has been removed because it is obsolete. Consider migrating to 'pcre2' instead.";

```suggestion
  pcre16 = throw "'pcre16' has been removed because it is obsolete. Consider migrating to 'pcre2' instead."; # Added 2025-05-29
```
