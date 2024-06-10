From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 10 Jun 2024 01:16:07 +0000
Message-ID: <317772.c2157006495@nixpkgs.nixlore.dev>
In-Reply-To: <317772@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#issuecomment-2157006495
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although I'm not sure about backporting because of [#317772 (comment)](https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1632475729).

We can let the backport PR be made and do any checks with CI and whatnot to ensure it is capable of handling this change and then merge.
