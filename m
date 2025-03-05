From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/direwolf
Date: Wed, 05 Mar 2025 00:13:17 +0000
Message-ID: <386286.c2699321961@nixpkgs.nixlore.dev>
In-Reply-To: <386286@nixpkgs.nixlore.dev>
References: <386286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386286#issuecomment-2699321961
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there are [some other](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=services.*.instances) modules that solve the problem of supporting multiple service instances by providing a `instances` option that's an attribute set used to generate multiple service units, so that might be a good approach.
