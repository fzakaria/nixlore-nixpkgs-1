From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sun, 06 Jul 2025 19:16:36 +0000
Message-ID: <422793.c3042349103@nixpkgs.nixlore.dev>
In-Reply-To: <422793@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#issuecomment-3042349103
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, but I should say that I think it’s okay to have a descriptive subject line if you’re writing something that is basically a new commit but it happens to apply the inverse diff of another commit. I think I’ve done that before, where I’ll have a “This reverts commit …” but it’s otherwise just a regular commit description. But I wouldn’t want people to bikeshed over that.
