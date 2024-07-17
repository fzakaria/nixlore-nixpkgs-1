From: "CryoMyst" <CryoMyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libidn2
Date: Wed, 17 Jul 2024 00:06:10 +0000
Message-ID: <315742.c2232039177@nixpkgs.nixlore.dev>
In-Reply-To: <315742@nixpkgs.nixlore.dev>
References: <315742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315742#issuecomment-2232039177
X-GitHub-Login: CryoMyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `boot.binfmt.emulatedSystems` and `nix.settings.extra-platforms` options I had and it seemed to build now on my computer.
