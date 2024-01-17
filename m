From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.jdk8: mark broken for musl
Date: Wed, 17 Jan 2024 20:30:19 +0000
Message-ID: <281621.c1896641435@nixpkgs.nixlore.dev>
In-Reply-To: <281621@nixpkgs.nixlore.dev>
References: <281621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281621#issuecomment-1896641435
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for that! Was broken with https://github.com/NixOS/nixpkgs/pull/281407, but now already fixed with https://github.com/NixOS/nixpkgs/pull/281412, it's really easy to mess up the GitHub workflows since they're not tested by default :sweat_smile:. You'll have to rebase unfortunately.
