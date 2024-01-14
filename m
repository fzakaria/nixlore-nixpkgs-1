From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Sun, 14 Jan 2024 04:28:05 +0000
Message-ID: <275195.rc1451653600@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1451549623@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1451549623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1451653600
X-GitHub-Login: samuela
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

I have also heard the `refs/tags` suggestion before, but AFAIK we don't have this written down in any established place yet. This seems like a good opportunity to advocate for the creation of a nixpkgs style guide to adjudicate on these sorts of things

in terms of this pr I don't have a preference either way
