From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock{,-color}: fails to unlock with pam_warn
Date: Sat, 26 Apr 2025 22:10:03 +0000
Message-ID: <401891.c2832652710@nixpkgs.nixlore.dev>
In-Reply-To: <401891@nixpkgs.nixlore.dev>
References: <401891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401891#issuecomment-2832652710
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> something as system-integrated as locking software

I think on my part I didn't realise that there was any real system integration going on at all! I figured i3lock was a standalone program that grabs the keyboard/mouse and draws a fullscreen window; I entirely missed that there's a PAM config file that must be installed system-wide for it to work at all. (Partly because NixOS previously included said config file by default, and partly because PAM seemed – and still seems – extraordinarily complicated and I don't want to have to learn about it any more than I have to...)
