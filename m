From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: fix darwin build
Date: Tue, 19 Nov 2024 00:49:59 +0000
Message-ID: <356983.r2444068430@nixpkgs.nixlore.dev>
In-Reply-To: <356983@nixpkgs.nixlore.dev>
References: <356983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356983#pullrequestreview-2444068430
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apple doesn’t ship a `.pc` file for `libiconv` so it seems like an issue of the Nix build system if it’s requiring it on macOS.
