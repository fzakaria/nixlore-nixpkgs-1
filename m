From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.10 -> 0.1.16, fix build
Date: Fri, 16 Aug 2024 06:57:24 +0000
Message-ID: <331327.c2292935036@nixpkgs.nixlore.dev>
In-Reply-To: <331327@nixpkgs.nixlore.dev>
References: <331327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331327#issuecomment-2292935036
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did build before, from logs seems to be hit by rust 1.80.0 update:
https://github.com/NixOS/nixpkgs/issues/332957

Will try to find out if some newer version of `fh` builds now without patches.
Or there is a need to also patch `time` in Cargo.lock manually.
