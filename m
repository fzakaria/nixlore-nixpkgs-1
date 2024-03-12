From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python311Packages.tpm2-pytss:_2.1.0_=E2=86=92_2?= =?utf-8?q?.2.1?=
Date: Tue, 12 Mar 2024 17:18:39 +0000
Message-ID: <288186.rc1521852657@nixpkgs.nixlore.dev>
In-Reply-To: <288186.patch.ad4a973a56c8@nixpkgs.nixlore.dev>
References: <288186@nixpkgs.nixlore.dev> <288186.patch.ad4a973a56c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288186#discussion_r1521852657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
> @@ -20,48 +20,27 @@
> [...]
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-W1tLFFb9wa7vPSw5cL6qB4yPfyZIyXppvPYMWi+VyJc=";
> +  # TODO: move that back to Pypi once https://github.com/tpm2-software/tpm2-pytss/issues/563 gets fixed

Why though? If they sometimes forgot to publish the source it feels pointless.
