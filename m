From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai: 1.17.0 -> 1.20.0
Date: Tue, 16 Apr 2024 13:08:48 +0000
Message-ID: <304363.rc1567331823@nixpkgs.nixlore.dev>
In-Reply-To: <304363.patch.5fd2a2067ec3@nixpkgs.nixlore.dev>
References: <304363@nixpkgs.nixlore.dev> <304363.patch.5fd2a2067ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304363#discussion_r1567331823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
> @@ -93,12 +93,12 @@ let
>        "3.12-aarch64-darwin" = getSrcFromPypi {
>          platform = "macosx_10_15_universal2";
>          dist = "cp312";
> -        hash = "sha256-9/jw/wr1oUD9pOadVAaMRL081iVMUXwVgnUMcG1UNvE=";
> +        hash = "sha256-Hgd6SDm+Pq094/BbTCRCadyi3wf0fOoLkFRMfp3BZC8=";

How come we have to update this despite the version not changing?
