From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tweak: extend platforms (linux -> unix)
Date: Tue, 14 Nov 2023 21:12:42 +0000
Message-ID: <267476.c1811318611@nixpkgs.nixlore.dev>
In-Reply-To: <267476@nixpkgs.nixlore.dev>
References: <267476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267476#issuecomment-1811318611
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting `makeFlags = [ "CC:=$(CC)" "LINK:=$(CC)" ];`, it should be able to override the hardcoded reference to gcc in the makefile.
