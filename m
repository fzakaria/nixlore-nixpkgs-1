From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubioath-flutter: add darwin support
Date: Fri, 01 Mar 2024 17:15:13 +0000
Message-ID: <291598.c1973574451@nixpkgs.nixlore.dev>
In-Reply-To: <291598@nixpkgs.nixlore.dev>
References: <291598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291598#issuecomment-1973574451
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not _super_ excited about this, because it isn't a from-source build. How much effort would it be to do a from-source build for Darwin? I guess that maybe the Flutter infrastructure in nixpkgs isn't there yet?

Failing that, please split the two derivations into a linux.nix and a darwin.nix and rather than putting two quite different things into the same file. This does maybe run the risk that the Darwin version will get out of sync with the Linux variant, though.
