From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ktorrent missing toolbar buttons
Date: Sat, 20 Apr 2024 01:00:39 +0000
Message-ID: <305420.c2067472252@nixpkgs.nixlore.dev>
In-Reply-To: <305420@nixpkgs.nixlore.dev>
References: <305420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305420#issuecomment-2067472252
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it can't find the kxmlgui layout files
```
kf.xmlgui: cannot find .rc file "kttorrentactivityui.rc" for component "ktorrent"
kf.xmlgui: cannot find .rc file "ktorrentui.rc" for component "ktorrent"
kf.xmlgui: cannot find .rc file "ktorrentui.rc" for component "ktorrent"
```
