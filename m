From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.3.2-rc.0 -> 0.3.2
Date: Thu, 18 Jul 2024 00:29:38 +0000
Message-ID: <326693.c2234898754@nixpkgs.nixlore.dev>
In-Reply-To: <326693@nixpkgs.nixlore.dev>
References: <326693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326693#issuecomment-2234898754
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reasons rocksdb sometimes has compilation/linking issues on MacOS when newer clangs are being used. In our own flake-based setup, we use stdenv clang11 or 12 on Darwin. Would that be an OK thing to do in here?
