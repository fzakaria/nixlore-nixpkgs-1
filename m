From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] poetry: 1.8.5 -> 2.0.0
Date: Sun, 05 Jan 2025 15:08:12 +0000
Message-ID: <371138.rc1903289555@nixpkgs.nixlore.dev>
In-Reply-To: <371138.patch.a0fea4f1bd22@nixpkgs.nixlore.dev>
References: <371138@nixpkgs.nixlore.dev> <371138.patch.a0fea4f1bd22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371138#discussion_r1903289555
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
> @@ -17,14 +17,27 @@ let
>        # We keep the override around even when the versions match, as
>        # it's likely to become relevant again after the next Poetry update.
>        poetry-core = super.poetry-core.overridePythonAttrs (old: rec {

I guess `rec` is not needed here?
