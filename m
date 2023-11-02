From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-beta.13 -> 1.1.0-rc.15
Date: Thu, 02 Nov 2023 21:16:28 +0000
Message-ID: <264658.rc1380785085@nixpkgs.nixlore.dev>
In-Reply-To: <264658.patch.650e51693197@nixpkgs.nixlore.dev>
References: <264658@nixpkgs.nixlore.dev> <264658.patch.650e51693197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264658#discussion_r1380785085
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -19,17 +19,23 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
> -    # Latest 1.1.0-beta.13 tip
> -    rev = "5d1e2f90e6901017ab3ef9b5fbc10e25a5451fd2";
> -    hash = "sha256-70yeHVOrCuC+H96UC84kly3CCQ+y1RGzF5K/2FIag/o=";
> +     # Latest 1.1.0-rc.15 tip

Spurious space before this comment?
