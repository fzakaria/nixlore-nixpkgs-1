From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 2.1.2 -> 2.2.0; {nixf,nixt}: init
Date: Sun, 02 Jun 2024 08:17:22 +0000
Message-ID: <316394.c2143746182@nixpkgs.nixlore.dev>
In-Reply-To: <316394@nixpkgs.nixlore.dev>
References: <316394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316394#issuecomment-2143746182
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just for my own information, what are the differences (pros/cons) in using `lib.recursiveUpdate` and the override mechanism implemented in this [file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/php/builders/v1/build-composer-project.nix)?

Just because it's handy? If there are more packages then we should definitely make a builder
