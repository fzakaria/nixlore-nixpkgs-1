From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: add nixpkgs-help
Date: Mon, 21 Apr 2025 23:11:02 +0000
Message-ID: <400381.c2819679550@nixpkgs.nixlore.dev>
In-Reply-To: <400381@nixpkgs.nixlore.dev>
References: <400381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400381#issuecomment-2819679550
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should be almost done (adding the release note later). However, the anchor links dont seem to work. I just get:
> LibreWolf can’t find the file at /nix/store/pxd1xag13i26xn1894vvyjsyccdwgn92-nixpkgs-manual/share/doc/nixpkgs/index.html#part-stdenv

When trying to click any anchor. There seems to be a mismatch in the name, as the anchors reference `index.html`, while the file is `manual.html`. Unsure if this is a mistake in the derivation, or if we should `substituteInPlace` somehow?
