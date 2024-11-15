From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] osu-lazer{,-bin}: 2024.1009.1 -> 2024.1115.3
Date: Fri, 15 Nov 2024 14:54:19 +0000
Message-ID: <356157.c2479069067@nixpkgs.nixlore.dev>
In-Reply-To: <356157@nixpkgs.nixlore.dev>
References: <356157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356157#issuecomment-2479069067
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > osu.AppImage> curl: (22) The requested URL returned error: 404
> 
> I did successfully built `osu-lazer-bin` before opening this PR, perhaps upstream removed the AppImage?
> 
> ```shellsession                                                                                                                                                                                                                                                                 
> $ nix-build -A osu-lazer-bin
> /nix/store/9qpc5n4z9a1m2343f7zzm51w0mc3zdpp-osu-lazer-bin-2024.1115.1
>                                                                                                                                                                                                                                                                        
> $ nix-build -A osu-lazer-bin.src
> /nix/store/m6r12jxf1wppva2jsmns2791yjqrch14-osu.AppImage
> ```

If this is the case they probably found some issue in this release. Maybe it is better to hold up the update until upstream release a new version.
