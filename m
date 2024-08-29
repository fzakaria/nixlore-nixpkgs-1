From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: home-manager problem with gtk settings
Date: Thu, 29 Aug 2024 18:04:43 +0000
Message-ID: <338209.c2318525323@nixpkgs.nixlore.dev>
In-Reply-To: <338209@nixpkgs.nixlore.dev>
References: <338209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338209#issuecomment-2318525323
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> **sie 29 17:28:33 87a9f8f3b6a231 hm-activate-vo7[4222]: Existing file '/home/vo7/.config/gtk-4.0/settings.ini' is in the way of '/nix/store/n7940bc89z3nrl5rzdcmny1a54kvq00s-home-manager-files>
> sie 29 17:28:34 87a9f8f3b6a231 hm-activate-vo7[4222]: Existing file '/home/vo7/.config/gtk-3.0/settings.ini' is in the way of '/nix/store/n7940bc89z3nrl5rzdcmny1a54kvq00s-home-manager-files>**
> ```
> 
> You will need to move or remove these two files before rebuilding your home-manager configuration.
> 
> Also, issues with home-manager should be reported on their tracker.

I know I commented this lines, where is their tracker,? is it possible to route this issue to their tracker?
