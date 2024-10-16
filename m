From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: don't include /var
Date: Wed, 16 Oct 2024 14:18:51 +0000
Message-ID: <348973.rc1803208571@nixpkgs.nixlore.dev>
In-Reply-To: <348973.patch.50d782b1ff07@nixpkgs.nixlore.dev>
References: <348973@nixpkgs.nixlore.dev> <348973.patch.50d782b1ff07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348973#discussion_r1803208571
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -17,6 +17,7 @@
>  , extraBuildCommands ? ""
>  , extraBuildCommandsMulti ? ""
>  , extraOutputsToInstall ? []
> +, extraPathsToLink ? []

This flag needs to be documented in the FHS section of the manual.
