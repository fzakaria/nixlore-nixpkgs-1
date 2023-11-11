From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tandoor-recipes: fix `django-allauth`
Date: Sat, 11 Nov 2023 18:36:47 +0000
Message-ID: <266469.rc1390268408@nixpkgs.nixlore.dev>
In-Reply-To: <266469.rc1390257374@nixpkgs.nixlore.dev>
References: <266469@nixpkgs.nixlore.dev> <266469.rc1390257374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266469#discussion_r1390268408
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tandoor-recipes.nix b/nixos/tests/tandoor-recipes.nix
> @@ -6,30 +6,6 @@ import ./make-test-python.nix ({ lib, ... }: {
>      # Setup using Postgres

Ah good catch.
