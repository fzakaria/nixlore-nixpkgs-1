From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alisthelper: init at 0.2.0-unstable-2025-01-04
Date: Sun, 06 Apr 2025 00:39:04 +0000
Message-ID: <396137.c2781153010@nixpkgs.nixlore.dev>
In-Reply-To: <396137@nixpkgs.nixlore.dev>
References: <396137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396137#issuecomment-2781153010
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a reason to bring it in unstable and not using their last release tag [v0.2.0](https://github.com/Xmarmalade/alisthelper/releases/tag/v0.2.0)? I do see that was a few months ago, but the project seems to have a history of pushing versions every ~6ish months, so maybe we should use those?
> 
> Upstream fixed the bug for linux in 465939e, which won't work properly without it. For newer commits, the build fails. So I think this is a suitable version.

That's reasonable
