From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunpaper: 2.0 -> 2.1
Date: Sun, 11 Aug 2024 18:46:01 +0000
Message-ID: <333553.c2282852463@nixpkgs.nixlore.dev>
In-Reply-To: <333553@nixpkgs.nixlore.dev>
References: <333553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333553#issuecomment-2282852463
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Might need to patch system config path.
> 
> It's not ready to merge yet?

Certainly not, it hardcodes `/usr`: https://github.com/hexive/sunpaper/compare/v2.0...v2.1#diff-72c1ef4cfe344b84e54b2bb60ed0c6d4a0c6958b0a5fa413b8240be765225cc5R216
