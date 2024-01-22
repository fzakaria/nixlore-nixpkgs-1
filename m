From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box2d: 2.3.1 -> 2.4.1
Date: Mon, 22 Jan 2024 20:11:27 +0000
Message-ID: <278856.c1904729043@nixpkgs.nixlore.dev>
In-Reply-To: <278856@nixpkgs.nixlore.dev>
References: <278856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278856#issuecomment-1904729043
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to use the glfw that’s already packaged in nixpkgs instead of the vendored one?

If not, the glfw derivation has the Carbon, Cocoa, Kernel, and OpenGL frameworks as `buildInputs` on Darwin.

https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/libraries/glfw/3.x.nix#L32
