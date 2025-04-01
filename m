From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Tue, 01 Apr 2025 12:36:23 +0000
Message-ID: <384691.rc2022769622@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc1990290127@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc1990290127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2022769622
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -114,6 +114,7 @@ let
>          "-D bundled-opus=OFF"
>          "-D bundled-speex=OFF"
>          "-D bundle-qt-translations=OFF"
> +        # "-D bundled-renamenoise=OFF" # not packaged in nixpkgs yet

Good point, I have noted that as a comment to make the next update easier.
