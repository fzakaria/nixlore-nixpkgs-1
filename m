From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Tue, 16 Jan 2024 12:35:00 +0000
Message-ID: <275195.rc1453367703@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1451549623@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1451549623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1453367703
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -129,15 +129,15 @@ let
> [...]
>    # history for bumped dependency pins!
>    src = fetchFromGitHub {
>      owner = "google-deepmind";
> -    repo = pname;
> -    rev = version;
> -    hash = "sha256-a8h30psoAlj9dI4j8IfY3WzWjY4MrRosGbvgt79s1BQ=";
> +    repo = "mujoco";
> +    rev = "refs/tags/${version}";

I guess that it was precisely the goal of https://github.com/NixOS/nixpkgs/pull/257099
