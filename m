From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.13.2 -> 0.14.1
Date: Mon, 28 Oct 2024 22:36:42 +0000
Message-ID: <337388.rc1819857916@nixpkgs.nixlore.dev>
In-Reply-To: <337388.rc1819835138@nixpkgs.nixlore.dev>
References: <337388@nixpkgs.nixlore.dev> <337388.rc1819835138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337388#discussion_r1819857916
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/frigate/default.nix b/pkgs/applications/video/frigate/default.nix
> @@ -136,11 +113,12 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      pyyaml
> +    pyzmq
>      requests
>      ruamel-yaml
>      scipy
>      setproctitle
> -    tensorflow
> +    tensorflow-bin

@mweinelt I see. That seems like a problem for all of `nixpkgs` (currently `frigate` seems to be the only one using `tensorflow-bin`).

Do you know this one?

> Does upstream document anywhere which version it needs?
