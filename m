From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: add codemirror.dlang.org to the list of dub mirrors
Date: Sun, 21 Apr 2024 08:50:27 +0000
Message-ID: <301963.c2067964949@nixpkgs.nixlore.dev>
In-Reply-To: <301963@nixpkgs.nixlore.dev>
References: <301963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301963#issuecomment-2067964949
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a place where it's documented: https://dub.pm/dub-reference/registries/ :

> env DUB_REGISTRY='https://code.dlang.org/;https://codemirror.dlang.org/' dub build
