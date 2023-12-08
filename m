From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: 1.10.3 -> 1.10.7
Date: Fri, 08 Dec 2023 14:48:10 +0000
Message-ID: <272763.rc1420585168@nixpkgs.nixlore.dev>
In-Reply-To: <272763.patch.780e8ab5a873@nixpkgs.nixlore.dev>
References: <272763@nixpkgs.nixlore.dev> <272763.patch.780e8ab5a873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272763#discussion_r1420585168
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -3,6 +3,7 @@
>  , buildPythonApplication
>  , qt5
>  , legendary-gl
> +, orjson

Quick question, why is this dependency being added? I didn't see it on the `setup.py`.
