From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backporting strategy for yazi plugins?
Date: Mon, 16 Jun 2025 01:26:13 +0000
Message-ID: <416356.c2974855410@nixpkgs.nixlore.dev>
In-Reply-To: <416356@nixpkgs.nixlore.dev>
References: <416356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416356#issuecomment-2974855410
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have much opinions on stable, unfortunately. I live in a rolling/unstable world only since the constant development/tweaking is my enjoyment. However, my understanding of production/backporting should be mostly limited to live services / hotfixes / new modules/packages. Unless there is a bit more patience on vetting whether a release is breaking, we shouldn't backport yazi and its plugins.
