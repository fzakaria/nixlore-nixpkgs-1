From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmospwd: Fix static compilation
Date: Sat, 18 Nov 2023 23:41:16 +0000
Message-ID: <268220.c1817678764@nixpkgs.nixlore.dev>
In-Reply-To: <268220@nixpkgs.nixlore.dev>
References: <268220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268220#issuecomment-1817678764
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should it be `platforms = [ "x86_64-linux" ];` or rather `platforms = platforms.x86;`? It should compile on darwin, fresbsd and windows as well

`platforms.x86_64`, maybe? It's homepage does say it works on non-linux platforms, https://www.cgsecurity.org/wiki/CmosPwd
