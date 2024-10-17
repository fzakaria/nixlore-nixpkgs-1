From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: 3.2.3 -> 3.2.4
Date: Thu, 17 Oct 2024 12:45:54 +0000
Message-ID: <349219.rc1804721553@nixpkgs.nixlore.dev>
In-Reply-To: <349219.rc1804285799@nixpkgs.nixlore.dev>
References: <349219@nixpkgs.nixlore.dev> <349219.rc1804285799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349219#discussion_r1804721553
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
> @@ -35,8 +35,8 @@ let
>      eigen3 = fetchFromGitLab {
>        owner = "libeigen";
>        repo = "eigen";
> -      rev = "f33af052e0e60d4aa367328e7d9dffc9dedca6d8";
> -      hash = "sha256-93I6MFIZ8tvdwTmiMihOaVVCdkWOTvXWZ5vYXzsMP+Q=";
> +      rev = "b396a6fbb2e173f52edb3360485dedf3389ef830";
> +      hash = "sha256-UroGjERR5TW9KbyLwR/NBpytXrW1tHfu6ZvQPngROq4=";

It doesn't let me provide `eigen` directly. I would need to patch the `cmake`.
We already talked about better managing those dependencies with @samuela and @tmplt  but I fear that none of us have the time currently...
