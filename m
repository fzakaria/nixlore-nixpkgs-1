From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Sun, 22 Jun 2025 11:15:39 +0000
Message-ID: <389291.c2994129779@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#issuecomment-2994129779
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps it doesn't break in a way that causes problems to people who are not using it?

I'm not 100% sure, but I thought  it does things like failing to build. If you think it's a good idea, then I'd like it to be included in the default config too. I just thought it would be prudent to separate concerns and not expose people to this potential annoyance. You can also see that it's not enabled in the hardened profile, https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/hardened.nix#L74-L76, so somebody at some point thought it was a good idea not to have this in a "secure" config, I don't know how much that makes you think about its inclusion in the default kernel.
