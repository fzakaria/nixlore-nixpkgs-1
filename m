From: "laozc" <laozc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build failure: zathura
Date: Tue, 19 Dec 2023 02:25:11 +0000
Message-ID: <274276.c1862001134@nixpkgs.nixlore.dev>
In-Reply-To: <274276@nixpkgs.nixlore.dev>
References: <274276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274276#issuecomment-1862001134
X-GitHub-Login: laozc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it was caused by tests target was triggered on Darwin.
https://github.com/NixOS/nixpkgs/blob/013efb1edc1b83d737cf691f7883913ec685a27a/pkgs/applications/misc/girara/default.nix#L62

`sccache` seems to be required as well but I couldn't get it work.
