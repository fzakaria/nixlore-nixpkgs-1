From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Tue, 18 Mar 2025 20:25:28 +0000
Message-ID: <390984.rc2001939991@nixpkgs.nixlore.dev>
In-Reply-To: <390984.rc2001580803@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev> <390984.rc2001580803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#discussion_r2001939991
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -154,10 +144,11 @@ python3Packages.buildPythonApplication {
>    nativeCheckInputs =
>      with python3Packages;
>      [
> -      pytestCheckHook
> -      pytest-cov
>        mock
> +      pytest-cov
> +      pytestCheckHook

solely to alpha sort them, I can break out into a separate commit or just undo if you don't want them.
