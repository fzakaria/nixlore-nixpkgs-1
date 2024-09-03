From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Tue, 03 Sep 2024 07:09:24 +0000
Message-ID: <338794.rc1741540483@nixpkgs.nixlore.dev>
In-Reply-To: <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1741540483
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,344 @@
> [...]
> +      --replace-fail "fprintf(_file, sParam.c_str());" "fprintf(_file, \"%s\", sParam.c_str());"
> +
> +    substituteInPlace \
> +      ./Common/Network/FileTransporter/src/manager.cpp \
> +      --replace-fail "../core" ""
> +    substituteInPlace \
> +      ./Test/Applications/TestDownloader/mainwindow.h \
> +      --replace-fail "../core" ""

(these are not patches because of issues with line endings, even with patch -l - should probably make it upstream anyway)
