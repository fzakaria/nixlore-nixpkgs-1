From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/build-support/writers/test.nix is dead code
Date: Sat, 20 Jan 2024 10:37:06 +0000
Message-ID: <277521.c1902061056@nixpkgs.nixlore.dev>
In-Reply-To: <277521@nixpkgs.nixlore.dev>
References: <277521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277521#issuecomment-1902061056
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they seem like useful tests, I think we should keep them in some form

currently pypy tests failing for me on master

despite being called writer tests, they also execute interpreters, they would seem like a good candidate for `passthru.tests`

@Lassulus what was original intent for those tests ?
