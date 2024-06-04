From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] process-cpp: Refactor & update
Date: Tue, 04 Jun 2024 10:33:21 +0000
Message-ID: <313759.rc1625767946@nixpkgs.nixlore.dev>
In-Reply-To: <313759.patch.977a1f05286b@nixpkgs.nixlore.dev>
References: <313759@nixpkgs.nixlore.dev> <313759.patch.977a1f05286b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313759#discussion_r1625767946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
> @@ -4,44 +4,64 @@
> [...]
>    src = fetchFromGitLab {
>      domain = "gitlab.com";
>      owner = "ubports";
>      repo = "development/core/lib-cpp/process-cpp";
> -    rev = "ee6d99a3278343f5fdcec7ed3dad38763e257310";
> -    sha256 = "sha256-jDYXKCzrg/ZGFC2xpyfkn/f7J3t0cdOwHK2mLlYWNN0=";
> +    rev = "7b0a829abcbcdd25d949e5f9e2c26bb985a58b31";
> +    sha256 = "sha256-Az+lSJ7uVR4pAWvOeah5vFtIPb12eKp0nAFF1qsHZXA=";

We might as well use hash now
