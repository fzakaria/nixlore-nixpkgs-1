From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot is broken on wlroots-based compositors because USE_WAYLAND_GRIM is not set.
Date: Sun, 24 Mar 2024 18:49:37 +0000
Message-ID: <292700.c2016903887@nixpkgs.nixlore.dev>
In-Reply-To: <292700@nixpkgs.nixlore.dev>
References: <292700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292700#issuecomment-2016903887
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure I'd call this a bug if there's no release with this code, though it seems like it will be some time before the next release: [flameshot-org/flameshot#3443](https://github.com/flameshot-org/flameshot/issues/3443)

Whether or not there's a release, it's still a bug.  There were more attempts to fix this 2-3 years back, but as you can read in that linked issue, the authors are currently not working on updates.

Since there's no official release, it might not make sense to issue an interim package update, but as long as I have my working flameshot, I'm happy.  I just wanted to share this with others who run into the same problem
