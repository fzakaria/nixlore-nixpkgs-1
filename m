From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n.inputMethod.ibus: add waylandFrontend option
Date: Mon, 24 Feb 2025 06:29:33 +0000
Message-ID: <384689.c2677536317@nixpkgs.nixlore.dev>
In-Reply-To: <384689@nixpkgs.nixlore.dev>
References: <384689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384689#issuecomment-2677536317
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, since you can't unset already set variables, setting them to an empty string also seems to work. This is actually how I found about all this: I needed to unset them, but instead of finding how to unset, I found out about fcitx5 and that there are similar modules in home-manager and that it's probably a good idea to copy this there too.

https://github.com/NixOS/nixpkgs/pull/278765
https://github.com/nix-community/home-manager/pull/5431

Although, since there is currently no ibus module in home-manager, I don't think I should add it, since I won't use it, yet I didn't know that home-manager has i18n module at all. If I only have one user, do you think it makes more sense to set i18n in home-manager? If so, then I will add ibus module there and use it over NixOS module.
