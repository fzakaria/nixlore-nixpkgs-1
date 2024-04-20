From: "desmond-git" <desmond-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ktorrent missing toolbar buttons
Date: Sat, 20 Apr 2024 11:29:02 +0000
Message-ID: <305420.c2067645511@nixpkgs.nixlore.dev>
In-Reply-To: <305420@nixpkgs.nixlore.dev>
References: <305420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305420#issuecomment-2067645511
X-GitHub-Login: desmond-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it can't find the kxmlgui layout files
> 
> ```
> kf.xmlgui: cannot find .rc file "kttorrentactivityui.rc" for component "ktorrent"
> kf.xmlgui: cannot find .rc file "ktorrentui.rc" for component "ktorrent"
> kf.xmlgui: cannot find .rc file "ktorrentui.rc" for component "ktorrent"
> ```

Is that something you could fix?

I see that on Arch Linux those files for package ktorrent 24.02.2 are in the folder /usr/share/kxmlgui5/ktorrent/.
On nix the files are in /nix/store/phi9j2i10065cqhs89wkr8c0ap1hrypx-ktorrent-24.02.1/share/kxmlgui6/ktorrent/.
Perhaps the Arch maintainers copied the files from the older version and that's why there is a kxmlgui5 folder instead of kxmlgui6. Maybe the buttons are present on Arch, I can not test now.

https://archlinux.org/packages/extra/x86_64/ktorrent/files/

If this can not be fixed then this report can be closed and I will have to either use hotkeys or switch to qbitorrent.
