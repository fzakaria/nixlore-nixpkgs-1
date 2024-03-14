From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron-bin is chronically outdated
Date: Thu, 14 Mar 2024 10:57:16 +0000
Message-ID: <295770.c1997171667@nixpkgs.nixlore.dev>
In-Reply-To: <295770@nixpkgs.nixlore.dev>
References: <295770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295770#issuecomment-1997171667
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I think we have a consensus that the old versions should be removed, I'm tagging the maintainers of packages that depend on them:

- [x] blockbench-electron: @ckiee #279795
- [x] breitbandmessung: @B4dM4n #295875
- [x] feishin: @onny #303638
- [ ] electron-fiddle: @andersk 
- [x] passky-desktop: @akkesm #296603
- [x] kuro: @LostAttractor #296483 
- [x] whalebird: @WolfangAukang @uninsane @Weathercold #284125 
- [x] etcher: @wegank #295853 
- [x] indiepass-desktop: @WolfangAukang #295882 
- [x] obinskit: @Shou #296146 
- [x] hyper-haskell: @rvl #295854 
- [x] teleprompter: @Scriptkiddi #295852 

I would kindly ask you to help with migrating these packages away from insecure electron versions, and keeping them updated in the future.
I'd explicitly encourage you to hack around, interact with upstream, see if a later electron version maybe works, open an issue to update the electron version in upstream.
