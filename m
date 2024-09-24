From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Beef
Date: Tue, 24 Sep 2024 12:28:41 +0000
Message-ID: <344087.c2371134048@nixpkgs.nixlore.dev>
In-Reply-To: <344087@nixpkgs.nixlore.dev>
References: <344087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344087#issuecomment-2371134048
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently taking a look at what it takes to build it and it seems like there are some `/usr/bin/*` hardcoded stuff, which you will probably need to replace with nixpkgs equivalent.
