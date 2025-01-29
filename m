From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.9 -> 6.9.1
Date: Wed, 29 Jan 2025 11:58:18 +0000
Message-ID: <377590.rc1933753493@nixpkgs.nixlore.dev>
In-Reply-To: <377590.patch.8233c9ceb11c@nixpkgs.nixlore.dev>
References: <377590@nixpkgs.nixlore.dev> <377590.patch.8233c9ceb11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377590#discussion_r1933753493
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -55,7 +55,7 @@ let
>          rustPlatform.fetchCargoVendor {
>            inherit src;
>            name = "mercurial-${version}";
> -          hash = "sha256-k/K1BupCqnlB++2T7hJxu82yID0jG8HwLNmb2eyx29o=";

Hrm, I'm getting `sha256-k/K1BupCqnlB++2T7hJxu82yID0jG8HwLNmb2eyx29o=` against staging on x86_64-linux and aarch64-linux.
