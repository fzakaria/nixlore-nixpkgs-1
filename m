From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 11:03:40 +0000
Message-ID: <262789.rc1368490996@nixpkgs.nixlore.dev>
In-Reply-To: <262789.rc1368427841@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.rc1368427841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1368490996
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -120,15 +79,15 @@ let
>    # We do not patch it since the script doesn't require engine artifacts(which are the only thing not added by the unwrapped derivation), so it shouldn't fail, and patching it will just be harder to maintain.
>    immutableFlutter = writeShellScript "flutter_immutable" ''

Oh I didn't know that. Also, where in the code do we specify to use the C implementation? is it by default now?
