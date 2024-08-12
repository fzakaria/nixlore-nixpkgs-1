From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] treewide: modernize python packages
Date: Mon, 12 Aug 2024 13:52:01 +0000
Message-ID: <334030.rc1713824110@nixpkgs.nixlore.dev>
In-Reply-To: <334030.patch.fc93476f3153@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev> <334030.patch.fc93476f3153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030#discussion_r1713824110
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-gravatar/default.nix b/pkgs/development/python-modules/flask-gravatar/default.nix
> @@ -41,16 +42,16 @@ buildPythonPackage rec {
>       -e "s|setup_requires=setup_requires,||g"
>      # pep8 is deprecated and cov not needed

```suggestion
    # pep8 is deprecated
```
