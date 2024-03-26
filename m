From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: 5.9.0 -> 5.10.0
Date: Tue, 26 Mar 2024 02:43:29 +0000
Message-ID: <298821.c2019283514@nixpkgs.nixlore.dev>
In-Reply-To: <298821@nixpkgs.nixlore.dev>
References: <298821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298821#issuecomment-2019283514
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao I see your eyes emoji but I think this would be a reasonable policy. Since I am listed as a maintainer of this package, I feel like it is my responsibility to test, and twice now I have felt like it has been a race to find issues before somebody merges it. If it gets merged before I test, I feel as if I have failed my responsibilities. I would like to open discussion on this topic.

Addendum: Especially since Electron packages are prone to breakage, I think it should be at least run before merge.
