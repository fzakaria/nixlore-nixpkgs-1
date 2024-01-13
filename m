From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Sat, 13 Jan 2024 15:12:50 +0000
Message-ID: <275195.rc1451549623@nixpkgs.nixlore.dev>
In-Reply-To: <275195.r1820031561@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.r1820031561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1451549623
X-GitHub-Login: tmplt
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

Does this pull in something else?
