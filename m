From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn-auth-ldap: fix build
Date: Tue, 12 Dec 2023 12:11:32 +0000
Message-ID: <273581.c1851917170@nixpkgs.nixlore.dev>
In-Reply-To: <273581@nixpkgs.nixlore.dev>
References: <273581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273581#issuecomment-1851917170
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's sensible. AFAICT, the thing I'm trying to modify/fix is supposed to originate from `objc.m4`, but where does that come from? If that's part of a package and is/can be fixed there and we can regenerate the `aclocal.m4`, that would probably be better.
