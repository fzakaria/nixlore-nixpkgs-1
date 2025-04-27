From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Sun, 27 Apr 2025 08:27:58 +0000
Message-ID: <402220.r2797542228@nixpkgs.nixlore.dev>
In-Reply-To: <402220@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#pullrequestreview-2797542228
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit concerned with how... young this package is. It's never a good sign when upstream doesn't include an install script and makes such a large number of assumptions about the underlying environment.

Are you sure that packaging and maintaining this is worth it? No other distro has packaged it officially, and I'm not sure how many people will actually use this.
