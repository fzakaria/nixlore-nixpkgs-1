From: "WillemToorenburgh" <WillemToorenburgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bizhawk
Date: Wed, 11 Sep 2024 23:17:11 +0000
Message-ID: <301131.c2344915932@nixpkgs.nixlore.dev>
In-Reply-To: <301131@nixpkgs.nixlore.dev>
References: <301131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301131#issuecomment-2344915932
X-GitHub-Login: WillemToorenburgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out they've already got some pretty extensive Nix usage in the repo! Of particular note is [`Dist/packages.nix`](https://github.com/TASEmulators/BizHawk/blob/master/Dist/packages.nix), which looks to be a pretty complete derivation definition. I wonder if just wholesale copying that file would be enough for NixPkgs... I feel like doing so would just be stealing/misappropriating @YoshiRulz 's fine work.
