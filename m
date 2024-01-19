From: "Amanse" <Amanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] winePackages.{stable,unstable,staging}: * -> 9.0; winetricks: 20230212 -> 20240105
Date: Fri, 19 Jan 2024 19:49:17 +0000
Message-ID: <281905.c1901014301@nixpkgs.nixlore.dev>
In-Reply-To: <281905@nixpkgs.nixlore.dev>
References: <281905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281905#issuecomment-1901014301
X-GitHub-Login: Amanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to compile right now, changes that should be made according to me
- waylandSupport flag set same as x11Support
- not adding the -wayland prefix based on the supportFlag

Will it be better to remove wayland sources now all together or should they be kept to make a seperate wayland package?
 
Will report back with the results of compiling

edit: still compiling lol
