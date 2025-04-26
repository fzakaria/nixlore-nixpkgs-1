From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock{,-color}: fails to unlock with pam_warn
Date: Sat, 26 Apr 2025 22:00:54 +0000
Message-ID: <401891.c2832648284@nixpkgs.nixlore.dev>
In-Reply-To: <401891@nixpkgs.nixlore.dev>
References: <401891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401891#issuecomment-2832648284
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm surprised to learn people are using something as system-integrated as locking software on NixOS without setting a NixOS option for it (what, are you just dropping them in `environment.systemPackages`?)

I think there is a significant number of people configuring stuff like this e.g. through home-manager or user profiles.
