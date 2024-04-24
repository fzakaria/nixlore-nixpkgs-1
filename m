From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: add codemirror.dlang.org to the list of dub mirrors
Date: Wed, 24 Apr 2024 22:46:42 +0000
Message-ID: <301963.c2075973859@nixpkgs.nixlore.dev>
In-Reply-To: <301963@nixpkgs.nixlore.dev>
References: <301963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301963#issuecomment-2075973859
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt don't do that.  unless you're using fakeHash (or an empty/missing hash, which will implicitly be replaced by fakeHash) fetchurl will allow curl to downgrade to http, opening up the possibility of MITM attacks.
