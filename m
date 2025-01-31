From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Fri, 31 Jan 2025 17:25:15 +0000
Message-ID: <370869.rc1937643791@nixpkgs.nixlore.dev>
In-Reply-To: <370869.rc1937641167@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev> <370869.rc1937641167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1937643791
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh b/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
> @@ -0,0 +1,15 @@
> +# shellcheck shell=bash
> +# This setup hook set the HOME environment variable to a writable directory.
> +
> +export HOME
> +
> +writableTmpDirAsHome () {

It wasn't needed so far, but it could be done in a future PR.
