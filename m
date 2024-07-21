From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: support both type-1 and type-2 appimages in binfmt
Date: Sun, 21 Jul 2024 13:25:54 +0000
Message-ID: <328662.c2241610922@nixpkgs.nixlore.dev>
In-Reply-To: <328662@nixpkgs.nixlore.dev>
References: <328662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328662#issuecomment-2241610922
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM but I'd like to see a little more testing on v1 images.

I'd leave this to anyone who wants to do this.

Appimage type 1 is deprecated and needs old version of appimagetool, and even if we cover one or a number of appimage type 1 executables, we still cannot guarantee that we cover all of them.

If you want to, you probably need to go through some old documentation, downloading the old tooling (thankfully it's also appimage), and then you can probably build a `hello`. I'm not very interested in doing this.
