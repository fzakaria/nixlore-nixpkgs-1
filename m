From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: 6.8.0 -> 6.8.1, reorganize everything
Date: Mon, 02 Dec 2024 15:23:32 +0000
Message-ID: <361047.rc1866048854@nixpkgs.nixlore.dev>
In-Reply-To: <361047.patch.2873053688b9@nixpkgs.nixlore.dev>
References: <361047@nixpkgs.nixlore.dev> <361047.patch.2873053688b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361047#discussion_r1866048854
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
> @@ -35,16 +35,18 @@ else # Only set up Qt once.
>      }
>      envBuildHostHooks+=(qmakePathHook)

We should convert other hooks to also use `addEnvHooks` while at it.
