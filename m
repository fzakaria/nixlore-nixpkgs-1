From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.django_5: 5.1 -> 5.2
Date: Thu, 12 Jun 2025 14:44:15 +0000
Message-ID: <416022.rc2142964635@nixpkgs.nixlore.dev>
In-Reply-To: <416022.rc2141995196@nixpkgs.nixlore.dev>
References: <416022@nixpkgs.nixlore.dev> <416022.rc2141995196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416022#discussion_r2142964635
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -161,16 +161,6 @@ let
> [...]
> -        version = "3.7.0-unstable-2025-03-14";
> -        src = fetchFromGitHub {
> -          owner = "rissson";
> -          repo = "django-tenants";
> -          rev = "156e53a6f5902d74b73dd9d0192fffaa2587a740";
> -          hash = "sha256-xmhfPgCmcFr5axVV65fCq/AcV8ApRVvFVEpq3cQSVqo=";
> -        };
> -      };

It's on 3.8 now: https://github.com/NixOS/nixpkgs/pull/411631
See https://github.com/django-tenants/django-tenants/issues/1156.
