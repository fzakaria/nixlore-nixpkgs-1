From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidjson-unstable: Remove C++11 mode.
Date: Fri, 23 Feb 2024 11:20:28 +0000
Message-ID: <290732.rc1500525849@nixpkgs.nixlore.dev>
In-Reply-To: <290732.patch.cac7e060ef10@nixpkgs.nixlore.dev>
References: <290732@nixpkgs.nixlore.dev> <290732.patch.cac7e060ef10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290732#discussion_r1500525849
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/unstable.nix b/pkgs/development/libraries/rapidjson/unstable.nix
> @@ -7,7 +7,6 @@
>  , gtest
>  , valgrind
>  # One of "11" or "17"; default in source is CXX 11

Remove this as well?
