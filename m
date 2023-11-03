From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: ignore hook propagated from buildPlatform
Date: Fri, 03 Nov 2023 06:20:42 +0000
Message-ID: <264964.rc1381195331@nixpkgs.nixlore.dev>
In-Reply-To: <264964.rc1381142201@nixpkgs.nixlore.dev>
References: <264964@nixpkgs.nixlore.dev> <264964.rc1381142201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264964#discussion_r1381195331
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
> @@ -1,3 +1,9 @@
> +if (( "$targetOffset" <= 0 )); then

My bad, I thought the strictDeps part would make it stricter in some way, bash conditional....
