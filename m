From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai: 1.17.0 -> 1.20.0
Date: Tue, 16 Apr 2024 21:55:36 +0000
Message-ID: <304363.rc1567981825@nixpkgs.nixlore.dev>
In-Reply-To: <304363.rc1567331823@nixpkgs.nixlore.dev>
References: <304363@nixpkgs.nixlore.dev> <304363.rc1567331823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304363#discussion_r1567981825
X-GitHub-Login: malob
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

FWIW, the hash I updated to, is the same has the hash [reported](https://pypi.org/project/pulsar-client/3.4.0/#copy-hash-modal-a0783d68-9339-4e46-b025-340783370db3) on PiPy (after converting from base64 to hex encoding).
