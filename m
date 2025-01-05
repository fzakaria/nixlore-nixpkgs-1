From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] poetry: 1.8.5 -> 2.0.0
Date: Sun, 05 Jan 2025 21:40:52 +0000
Message-ID: <371138.rc1903344653@nixpkgs.nixlore.dev>
In-Reply-To: <371138.rc1903289555@nixpkgs.nixlore.dev>
References: <371138@nixpkgs.nixlore.dev> <371138.rc1903289555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371138#discussion_r1903344653
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
> @@ -17,14 +17,27 @@ let
>        # We keep the override around even when the versions match, as
>        # it's likely to become relevant again after the next Poetry update.
>        poetry-core = super.poetry-core.overridePythonAttrs (old: rec {

Fair enough... but can't we use `old.version` ?
