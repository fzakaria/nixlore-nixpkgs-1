From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpng
Date: Tue, 06 Feb 2024 09:56:41 +0000
Message-ID: <278130.c1929156887@nixpkgs.nixlore.dev>
In-Reply-To: <278130@nixpkgs.nixlore.dev>
References: <278130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278130#issuecomment-1929156887
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SIGPIPE would probably mean that the `tar` part exited.

Presuming that `tar` knows when everything is ok, it should then suffice to disregard the error code from the `xz` invocation (https://github.com/zeuner/nixpkgs/blob/xz-unpack-issue-workaround/pkgs/development/libraries/libpng/setup-xz-workaround.sh#L1051).
