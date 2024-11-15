From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git fails to fetch via curl 8.11.0
Date: Fri, 15 Nov 2024 10:05:45 +0000
Message-ID: <356114.c2478463610@nixpkgs.nixlore.dev>
In-Reply-To: <356114@nixpkgs.nixlore.dev>
References: <356114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356114#issuecomment-2478463610
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream fix is this thing? [curl/curl@0cdde0f](https://github.com/curl/curl/commit/0cdde0fdfbeb8c35420f6d03fa4b77ed73497694)
> 
> (For me `git fetch` still succeeds anyway, probably because missing `.netrc`.)

The commit that closed the upstream issue is https://github.com/curl/curl/commit/f5c616930b5cf148b1b2632da4f5963ff48bdf88
