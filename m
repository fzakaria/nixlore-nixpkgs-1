From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.quack: fix info
Date: Wed, 01 May 2024 09:39:41 +0000
Message-ID: <308221.rc1586068637@nixpkgs.nixlore.dev>
In-Reply-To: <308221.patch.e7fe9d6f937a@nixpkgs.nixlore.dev>
References: <308221@nixpkgs.nixlore.dev> <308221.patch.e7fe9d6f937a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308221#discussion_r1586068637
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/quack.nix b/pkgs/applications/video/mpv/scripts/quack.nix
> @@ -1,19 +1,21 @@
> [...]
>  
>    version = "unstable-2020-05-26";
>    src = fetchFromGitHub {
>      owner = "CounterPillow";
> -    repo  = pname;
> -    rev   = "1c87f36f9726d462dd112188c04be54d85692cf3";
> -    hash  = "sha256-dEnJbS8RJoAxpKINdoMHN4l7vpEdf7+C5JVWpK0VXMw=";
> +    repo = "mpv-quack";

Is there a particular reason for dropping `repo = pname;` ?
FWIW, that's pretty-much the convention within `mpvScripts`
