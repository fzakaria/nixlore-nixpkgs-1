From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: fix build
Date: Sat, 13 Jul 2024 08:10:55 +0000
Message-ID: <326600.c2226817182@nixpkgs.nixlore.dev>
In-Reply-To: <326600@nixpkgs.nixlore.dev>
References: <326600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326600#issuecomment-2226817182
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I have no context here. Is there an issue upstream talking about this?

It's a compiler hardening feature of nixpkgs: https://github.com/NixOS/nixpkgs/blob/16007071b43642878d8fe244ef5064b1e1e9caf1/pkgs/build-support/cc-wrapper/add-hardening.sh#L121
And it's not supported by the epbf target. There wouldn't be an upstream issue because this nothing that upstream would ever do as this is only useful for normal userland binaries.
