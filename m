From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: {target->host}Platform non-compiler-ish packages
Date: Mon, 13 Nov 2023 21:05:31 +0000
Message-ID: <267229.c1809120488@nixpkgs.nixlore.dev>
In-Reply-To: <267229@nixpkgs.nixlore.dev>
References: <267229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267229#issuecomment-1809120488
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gobject-introspection` compiles code, but via an emulator because it's not a cross-compiler :weary:
