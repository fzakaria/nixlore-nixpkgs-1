From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] GNOME: update extensions for v46
Date: Tue, 09 Apr 2024 18:20:38 +0000
Message-ID: <302860.rc1558112793@nixpkgs.nixlore.dev>
In-Reply-To: <302860.rc1558036324@nixpkgs.nixlore.dev>
References: <302860@nixpkgs.nixlore.dev> <302860.rc1558036324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302860#discussion_r1558112793
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/argos/default.nix b/pkgs/desktops/gnome/extensions/argos/default.nix
> @@ -1,14 +1,19 @@
> [...]
> +  version = "unstable-2024-04-03";
>  
>    src = fetchFromGitHub {
>      owner = "p-e-w";
>      repo = "argos";
> -    rev = "adfaa31e8c08f7b59e9492891a7e6f753c29b35e";  # https://github.com/p-e-w/argos/pull/150
> -    hash = "sha256-st8AeMRtkvM4M/Z70qopjw9Yx0t9l0DsUke4ClQtcBU=";
> +    rev = "0449229e11bc2bb5c66e6f1d8503635cdf276bcf";  # https://github.com/p-e-w/argos/pull/150

All the relevant PRs are merged but there's no tagged release, I've updated the link to the GNOME 46 PR instead of the 45 one but if the preference is to just drop the link please let me know.
