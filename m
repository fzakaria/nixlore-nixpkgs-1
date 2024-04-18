From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.immunotation: cache external URLs
Date: Thu, 18 Apr 2024 19:19:31 +0000
Message-ID: <303724.c2065025492@nixpkgs.nixlore.dev>
In-Reply-To: <303724@nixpkgs.nixlore.dev>
References: <303724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303724#issuecomment-2065025492
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That could be an option, actually. Normally it is retrieved once, at install time, so it's not that different here. Other possibility could be to retrieve it in .onLoad() but that would require some  more excessive patching.
