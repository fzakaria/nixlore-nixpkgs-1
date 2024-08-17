From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Sat, 17 Aug 2024 18:24:31 +0000
Message-ID: <335342.c2294935105@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2294935105
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-doc should have its plugin turned off entirely. it's not required if `:doc` knows how to do lambdas, which I've heard rumours has been implemented in some cppnix version?

How does one verify that it works? We could otherwise also pin it to an old version and leave it to its maintainers to fix it.
