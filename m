From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: allow strings for `addresses`
Date: Sat, 12 Oct 2024 14:54:03 +0000
Message-ID: <342307.c2408591493@nixpkgs.nixlore.dev>
In-Reply-To: <342307@nixpkgs.nixlore.dev>
References: <342307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342307#issuecomment-2408591493
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think `[Address]` sections and the plural option name make more sense and are at the same time more powerful, because they allow further [customization](https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#%5BAddress%5D%20Section%20Options).
