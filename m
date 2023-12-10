From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: change screenrc assertion to warning
Date: Sun, 10 Dec 2023 11:46:10 +0000
Message-ID: <272819.c1848941505@nixpkgs.nixlore.dev>
In-Reply-To: <272819@nixpkgs.nixlore.dev>
References: <272819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272819#issuecomment-1848941505
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, making it impossible to configure the module without enabling it is also not good, as mentioned in Sandro's comment.

Agreed. Any my problem now is that a (semantically) valid NixOS configuration now gets a warning with no way to turn it off.

OTOH I'm wondering if it really makes sense to use the module in the first place when configuring `/etc/screenrc` since it's effectively  a small wrapper over `environment.etc` in that regard.
