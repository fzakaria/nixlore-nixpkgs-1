From: "Morxemplum" <Morxemplum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher-qt: Cant play multiplayer world and the audio is not working
Date: Tue, 11 Mar 2025 05:11:31 +0000
Message-ID: <380493.c2712655930@nixpkgs.nixlore.dev>
In-Reply-To: <380493@nixpkgs.nixlore.dev>
References: <380493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380493#issuecomment-2712655930
X-GitHub-Login: Morxemplum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try to grab some logs somewhere? Also [@Morxemplum](https://github.com/Morxemplum) [@phanirithvij](https://github.com/phanirithvij)

Hm. Interesting. Perhaps this is the bug that is being referred to with the latest mcpelauncher update?

But yeah if you need to get logs, make sure that you are running the client on the terminal by running the following command

`mcpelauncher-client -dg ~/.local/share/mcpelauncher/versions/1.21.62.01`. Or of course, replace the version number with one you have installed.
