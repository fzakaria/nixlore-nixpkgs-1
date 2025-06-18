From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash-language-server: 5.4.0 -> 5.6.0
Date: Wed, 18 Jun 2025 10:28:10 +0000
Message-ID: <374405.c2983638333@nixpkgs.nixlore.dev>
In-Reply-To: <374405@nixpkgs.nixlore.dev>
References: <374405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374405#issuecomment-2983638333
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See this package for an example

Thanks for trying to help @gepbird, but that example doesn't seem applicable to me. There are no workspaces there, and `bash-language-server` doesn't have a `build` script defined in any of the `package.json` files. There's only a `compile` script defined which is already spawned in `buildPhase`.
