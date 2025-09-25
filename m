From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: l2tp strongswan with networkmanager not working
Date: Thu, 25 Sep 2025 23:05:03 +0000
Message-ID: <375352.c3336190980@nixpkgs.nixlore.dev>
In-Reply-To: <375352@nixpkgs.nixlore.dev>
References: <375352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375352#issuecomment-3336190980
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd propose: patch our strongswan so that it falls back to `$out/etc/strongswan.conf` if `/etc/strongswan.conf` is not present.
