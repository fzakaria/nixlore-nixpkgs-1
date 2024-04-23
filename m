From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Euro symbol not displayed on console (consider adding console.keyMapToggle)
Date: Tue, 23 Apr 2024 05:08:05 +0000
Message-ID: <301419.c2071418073@nixpkgs.nixlore.dev>
In-Reply-To: <301419@nixpkgs.nixlore.dev>
References: <301419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301419#issuecomment-2071418073
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea what localectl set-keymap is supposed to do. In any case, you don't need systemd to do that.
> If you want to quickly change the keymap just do sudo loadkeys euro2.

I've Just tried `loadkeys euro2` directly from console and euro symbol is still not present with this configuration and another symbol (a vertical bar with to 2 horizontals, I don't know what is this symbol) is displayed instead.
