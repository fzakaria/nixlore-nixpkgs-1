From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Fri, 01 Dec 2023 12:27:37 +0000
Message-ID: <269551.c1836039105@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1836039105
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Neither. I'd put a short informative message and a link to a short-medium overview on what the user could do to remedy their problem.

I have to admit that I don't see the issue with the current message, especially since it allows simple copy/paste (people might forget the name `steam-run` and be too lazy to open the link) without opening a link. Also, the advantage of this message is that we can also adapt it to the version of NixOs the user is running (maybe in NixOs 24.11, nix-ld will be replaced with another module, in which case people running NixOs 23.11 will get an error when enabling this new module).
