From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novops gets built twice
Date: Mon, 26 Aug 2024 14:59:57 +0000
Message-ID: <337466.c2310427384@nixpkgs.nixlore.dev>
In-Reply-To: <337466@nixpkgs.nixlore.dev>
References: <337466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337466#issuecomment-2310427384
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks okay. Cargo do work like this and I've observed a lot similar patterns in other rust packages. If there isn't a test for the package, the best option is to disable it. See https://nixos.org/manual/nixpkgs/unstable/#disabling-package-tests
