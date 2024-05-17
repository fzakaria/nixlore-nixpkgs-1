From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add electron-chromedriver
Date: Fri, 17 May 2024 07:22:40 +0000
Message-ID: <309387.r2062517272@nixpkgs.nixlore.dev>
In-Reply-To: <309387@nixpkgs.nixlore.dev>
References: <309387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309387#pullrequestreview-2062517272
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution to nixpkgs! :purple_heart: 

Does the version scheme follow the same [release timeline as electron itself](https://www.electronjs.org/docs/latest/tutorial/electron-timelines#timeline)? If so, I would suggest to drop electron-chromedriver_{24,27} for EOL reasons and perhaps v28 as well since it will become EOL in less than a month as well.

Will do a more thorough review later.
