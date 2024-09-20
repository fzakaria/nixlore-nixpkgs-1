From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Fri, 20 Sep 2024 08:21:24 +0000
Message-ID: <298209.c2363148822@nixpkgs.nixlore.dev>
In-Reply-To: <298209@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#issuecomment-2363148822
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this currently build correctly on `aarch64-linux`? I just tried to cross-compile using `pkgsCross.aarch64-multiplatform` on an `x86_64-linux` machine but one of the libloragw libraries failed to build.
