From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Thu, 21 Dec 2023 23:01:25 +0000
Message-ID: <274591.rc1434577608@nixpkgs.nixlore.dev>
In-Reply-To: <274591.patch.e130ee33a11a@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev> <274591.patch.e130ee33a11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591#discussion_r1434577608
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh b/pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh
> @@ -0,0 +1,68 @@
> +#!/usr/bin/env bash
> +# shellcheck disable=SC2016

I think you don't need this anymore
