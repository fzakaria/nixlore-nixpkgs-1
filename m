From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: add wayland support
Date: Sat, 17 Aug 2024 06:48:08 +0000
Message-ID: <335099.c2294704434@nixpkgs.nixlore.dev>
In-Reply-To: <335099@nixpkgs.nixlore.dev>
References: <335099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335099#issuecomment-2294704434
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package compiles and works with `withWayland=true` (tested in Xwayland and pure Wayland environment) and `withWayland=false`.

Compiling without X11 support (`withX11=false`) fails. This is an [upstream issue](https://github.com/godotengine/godot/pull/73504) and will be fixed. I thus added a comment in the package file.
