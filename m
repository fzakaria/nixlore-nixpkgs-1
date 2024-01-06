From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: disable updates when policies when programs.firefox.policies is defined
Date: Sat, 06 Jan 2024 17:04:31 +0000
Message-ID: <275637.c1879755662@nixpkgs.nixlore.dev>
In-Reply-To: <275637@nixpkgs.nixlore.dev>
References: <275637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275637#issuecomment-1879755662
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We disable the updater at build time, so I wonder how any of this happens at all.

https://github.com/NixOS/nixpkgs/blob/4166d6026065b381ae0bb43ed10fcba2103238c4/pkgs/applications/networking/browsers/firefox/common.nix#L375

If this is about the `-bin` packages, I don't really care. Also, I don't maintain this module. @danth
