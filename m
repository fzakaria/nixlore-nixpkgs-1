From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/plasma/systemsettings: add some dependencies
Date: Mon, 18 Mar 2024 01:21:35 +0000
Message-ID: <296619.rc1527671152@nixpkgs.nixlore.dev>
In-Reply-To: <296619.rc1527532428@nixpkgs.nixlore.dev>
References: <296619@nixpkgs.nixlore.dev> <296619.rc1527532428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296619#discussion_r1527671152
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/systemsettings/default.nix b/pkgs/kde/plasma/systemsettings/default.nix
> @@ -1,4 +1,16 @@
> [...]
> +  plasma-workspace,
> +}:
>  mkKdeDerivation {
>    pname = "systemsettings";
> +  extraBuildInputs = [
> +    knewstuff
> +    kdeclarative
> +    ksvg

My mistake, I have removed it.
