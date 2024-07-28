From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: fix 32bit driver check, use 32bit compatible ldd, make pressure-vessel better
Date: Sun, 28 Jul 2024 19:50:10 +0000
Message-ID: <330468.rc1694313665@nixpkgs.nixlore.dev>
In-Reply-To: <330468.rc1694313431@nixpkgs.nixlore.dev>
References: <330468@nixpkgs.nixlore.dev> <330468.rc1694313431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330468#discussion_r1694313665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -15,6 +15,10 @@
>  , extraBuildCommands ? ""
>  , extraBuildCommandsMulti ? ""
>  , extraOutputsToInstall ? []
> +# Whether to symlink /usr/lib* or copy files directly
> +# This is mainly a workaround for steam pressure-vessel bug tracked at

I've read somewhere in their docs to better report issues on the GitHub. Probably that they can manage things more easily and they had similar issues in that repo in the past.
