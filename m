From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: Darwin cross-compiler build fixes
Date: Sun, 03 Dec 2023 07:54:23 +0000
Message-ID: <271787.c1837400636@nixpkgs.nixlore.dev>
In-Reply-To: <271787@nixpkgs.nixlore.dev>
References: <271787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271787#issuecomment-1837400636
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, why is aarch64-darwin cross compiling broken on gcc11 only?

It’s broken on that and older. The reason for calling out GCC 11 is the native compiler builds and works on aarch64-darwin.
