From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: enable darwin builds; also some of its derivatives (thunderbird, librewolf, floorp)
Date: Sat, 26 Oct 2024 14:10:47 +0000
Message-ID: <350384.r2397260401@nixpkgs.nixlore.dev>
In-Reply-To: <350384@nixpkgs.nixlore.dev>
References: <350384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350384#pullrequestreview-2397260401
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I skimmed the code while this was being worked on and it seems good. After discussion with @mweinelt we concluded that this should wait until after the 24.11 branch‐off as a “trial run”, as we want to make sure Darwin support for this package will be sustainable and that it won’t get in the way of shipping security updates to Linux users.
