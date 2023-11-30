From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.11] skarnet.org November 2023 release (2)
Date: Thu, 30 Nov 2023 22:52:28 +0000
Message-ID: <271301.r1758624737@nixpkgs.nixlore.dev>
In-Reply-To: <271301@nixpkgs.nixlore.dev>
References: <271301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271301#pullrequestreview-1758624737
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I'm inclined to consider the s6-networking changes non-breaking for release purposes, since it sounds like the circumstances in which they are breaking are very minor.

Me too.  @figsoda @RaitoBezarius please consider merging this backport; it won't break anything and if it does you can blame me.

Edit: minor note: I don't use `tipidee` so actually I can't vouch for that.  But it's such pre-alpha software that I can't imagine anybody is using it in a serious way.  If you're super-paranoid maybe drop c9517c65c8f1fa9e3819c3d84b830329f7ce2a46 from this PR but I don't think that's really necessary.

Reviewed-by: ghost <ghost@users.noreply.github.com>
