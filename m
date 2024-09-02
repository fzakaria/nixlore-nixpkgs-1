From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkosi: 22 -> 24.3-unstable-2024-08-28
Date: Mon, 02 Sep 2024 09:39:24 +0000
Message-ID: <338962.rc1740620745@nixpkgs.nixlore.dev>
In-Reply-To: <338962.patch.67e42aa05398@nixpkgs.nixlore.dev>
References: <338962@nixpkgs.nixlore.dev> <338962.patch.67e42aa05398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338962#discussion_r1740620745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -97,27 +116,21 @@ buildPythonApplication rec {
>      pytestCheckHook
>    ];
>  
> -  pythonImportsCheck = [
> -    "mkosi"

Why was this dropped?
