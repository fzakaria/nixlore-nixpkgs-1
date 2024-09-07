From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swiProlog` with lsp in `extraPacks` no longer builds
Date: Sat, 07 Sep 2024 14:38:38 +0000
Message-ID: <336326.c2335286373@nixpkgs.nixlore.dev>
In-Reply-To: <336326@nixpkgs.nixlore.dev>
References: <336326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336326#issuecomment-2335286373
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swi-prolog 9.2.7 backported the PR mentioned above. I've modified the package definition to supply the proper flag which suppresses git use during extraPacks install.
