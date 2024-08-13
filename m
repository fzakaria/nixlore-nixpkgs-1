From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Tue, 13 Aug 2024 14:36:33 +0000
Message-ID: <334216.c2286419161@nixpkgs.nixlore.dev>
In-Reply-To: <334216@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#issuecomment-2286419161
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run the build (without my patch) with the CMake flags `--trace` and `-DCMAKE_VERBOSE_MAKEFILE=ON`, which resulted in the following build log:

https://gist.github.com/jnsgruk/58056b865692638271683b8f93eb2e42

(cc: @emilylange)
