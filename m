From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] containerd: 1.7.23 -> 2.0.0
Date: Mon, 18 Nov 2024 08:49:27 +0000
Message-ID: <356618.c2482305660@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618#issuecomment-2482305660
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native `aarch64-linux` build now also fails, but due to `disallowedReferences`

adding `GOFLAGS = [ "-trimpath" ];` will fix it, but why did this work without it when cross-compiling?

and also - what is this lol?
https://github.com/containerd/containerd/blob/a4579956c0c951061dc86eef98029a9e29a65828/Makefile#L139
