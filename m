From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvlc: build reproducibly
Date: Thu, 17 Apr 2025 10:51:51 +0000
Message-ID: <396853.c2812492384@nixpkgs.nixlore.dev>
In-Reply-To: <396853@nixpkgs.nixlore.dev>
References: <396853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396853#issuecomment-2812492384
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for drafting was that I wanted to wait for an upstream response. I think the upstream reception of https://code.videolan.org/videolan/vlc/-/merge_requests/7149 is good enough to vendor the patch (they are only concerned about dates and that most distros can't ship the cache file at all, but neither of those apply to nixpkgs).
