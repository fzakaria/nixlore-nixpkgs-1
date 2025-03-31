From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Mon, 31 Mar 2025 21:18:14 +0000
Message-ID: <384691.rc2021778442@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc1990290127@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc1990290127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2021778442
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -114,6 +114,7 @@ let
>          "-D bundled-opus=OFF"
>          "-D bundled-speex=OFF"
>          "-D bundle-qt-translations=OFF"
> +        # "-D bundled-renamenoise=OFF" # not packaged in nixpkgs yet

I wasn't aware that the switch already happened. So yeah, we don't need this commit. Please remove.

> I thought this nicely helps a future maintainer to realize that he can now use that nix included library when it ever gets packaged.

Any person should always read the Mumble documentation for details and not the nixpkgs code. We don't need to reinvent the wheel.
