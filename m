From: "azuline" <azuline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock{,-color}: fails to unlock with pam_warn
Date: Sun, 27 Apr 2025 00:10:39 +0000
Message-ID: <401891.c2832807353@nixpkgs.nixlore.dev>
In-Reply-To: <401891@nixpkgs.nixlore.dev>
References: <401891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401891#issuecomment-2832807353
X-GitHub-Login: azuline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, this is a serious breaking change. Do you really think that cleaning up the pam module a bit is worth the risk of locking people out of their system? I would revert this immediately.

I agree, I have come here after being locked out of my system and `pkill`ing i3lock a few times.

I configure this through home-manager as it is colocated with my desktop/i3/theming setup.
