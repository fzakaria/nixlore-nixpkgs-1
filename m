From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnome.zenity (cross-compile to aarch64-linux)
Date: Sat, 25 Nov 2023 12:34:33 +0000
Message-ID: <269706.c1826298050@nixpkgs.nixlore.dev>
In-Reply-To: <269706@nixpkgs.nixlore.dev>
References: <269706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269706#issuecomment-1826298050
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin but why zenity depends on qt*? It pure gtk4+adwaita app, it shouldn't

You can see the dependency graph in the error
