From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php-simplexml-8.1.2
Date: Wed, 31 Jul 2024 11:52:44 +0000
Message-ID: <331126.c2260342214@nixpkgs.nixlore.dev>
In-Reply-To: <331126@nixpkgs.nixlore.dev>
References: <331126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331126#issuecomment-2260342214
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> forgive my ignorance, but what needs to happen for the fix on master to make its way to the unstable channel? I would love to be able to rebuild my system soon

Well if you only need to rebuild your system again and you don't necessarily care about the updates you're missing out on, you can try using a previous version of your flake.lock file
