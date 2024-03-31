From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.diffHic: fix deps
Date: Sun, 31 Mar 2024 21:49:25 +0000
Message-ID: <300545.c2028913574@nixpkgs.nixlore.dev>
In-Reply-To: <300545@nixpkgs.nixlore.dev>
References: <300545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300545#issuecomment-2028913574
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, because the package was double-broken (one of its deps was also broken). If I just include the 2nd commit, it won't compile. But I think the 1st commit just disappear when merging, bcz it's already merged in r-updates now. (wasn't when I made the pull req)
