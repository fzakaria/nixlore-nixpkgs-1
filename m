From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Wed, 30 Jul 2025 15:12:54 +0000
Message-ID: <409797.rc2243047666@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2236574435@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2236574435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2243047666
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -623,6 +628,58 @@ let
>        maintainers =
>          attrs.meta.maintainers or [ ] ++ concatMap (team: team.members or [ ]) attrs.meta.teams or [ ];
>      }
> +    // {

Done.
