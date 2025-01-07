From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: foundationdb
Date: Tue, 07 Jan 2025 08:32:57 +0000
Message-ID: <370345.c2574679569@nixpkgs.nixlore.dev>
In-Reply-To: <370345@nixpkgs.nixlore.dev>
References: <370345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370345#issuecomment-2574679569
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likly do to the stdenv bump to GCC 14. I've pinned foundationdb on my system to 7eeab251bbb9af3835f60106a7a407e9cc0998fe where `stdenv` still uses GCC 13.
