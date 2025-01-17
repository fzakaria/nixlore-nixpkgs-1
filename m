From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: fix --option parse, make --quiet a count
Date: Fri, 17 Jan 2025 13:17:25 +0000
Message-ID: <374063.c2598350479@nixpkgs.nixlore.dev>
In-Reply-To: <374063@nixpkgs.nixlore.dev>
References: <374063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374063#issuecomment-2598350479
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg test nixos-rebuild-ng

`test` is for `nixosTest`, you probably wanted `@ofborg build nixos-rebuild-ng.tests` in this case.

But I will merge since the tests already run.
