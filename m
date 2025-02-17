From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textual: disable failing test
Date: Mon, 17 Feb 2025 01:32:33 +0000
Message-ID: <382679.rc1957480537@nixpkgs.nixlore.dev>
In-Reply-To: <382679.rc1957469912@nixpkgs.nixlore.dev>
References: <382679@nixpkgs.nixlore.dev> <382679.rc1957469912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382679#discussion_r1957480537
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -92,6 +92,8 @@ buildPythonPackage rec {
>        # https://github.com/Textualize/textual/issues/5327
>        "test_cursor_page_up"
>        "test_cursor_page_down"
> +
> +      "test_async_reactive_watch_callbacks_go_on_the_watcher"

Why do we think that disabling `test_async_reactive_watch_callbacks_go_on_the_watcher` is the fix for this issue? I was able to build the package on darwin, with the same warning occurring in the test output.

Can you post more of the logs you got from textual failing to build on your system?
