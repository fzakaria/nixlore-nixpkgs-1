From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Tue, 12 Nov 2024 09:02:16 +0000
Message-ID: <355010.rc1837719083@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1837625261@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1837625261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1837719083
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
> @@ -42,6 +52,7 @@ let
>            services.postgresql = {
>              inherit (package) ;

Also 🙈 ...

for letting that one slip in the review.
