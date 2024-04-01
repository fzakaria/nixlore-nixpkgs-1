From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: actually fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Mon, 01 Apr 2024 17:16:24 +0000
Message-ID: <295012.c2030184149@nixpkgs.nixlore.dev>
In-Reply-To: <295012@nixpkgs.nixlore.dev>
References: <295012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295012#issuecomment-2030184149
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@floki that's not a relative module, that's a system module.  i believe that is related to #286822, not this.
