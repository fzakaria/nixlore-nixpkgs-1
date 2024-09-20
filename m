From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] protontricks: 1.11.1 -> 1.12.0
Date: Fri, 20 Sep 2024 00:25:46 +0000
Message-ID: <343068.rc1767768735@nixpkgs.nixlore.dev>
In-Reply-To: <343068.rc1767675950@nixpkgs.nixlore.dev>
References: <343068@nixpkgs.nixlore.dev> <343068.rc1767675950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343068#discussion_r1767768735
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdf/default.nix b/pkgs/development/python-modules/vdf/default.nix
> @@ -13,17 +15,30 @@ buildPythonPackage rec {
> [...]
>      mock
>      pytestCheckHook
>    ];
> +
>    pythonImportsCheck = [ "vdf" ];
>  
> +  # The default python updater doesn't work because pygls doesn't use
> +  # GitHub releases, only tags

How so? I just added it in this PR.
