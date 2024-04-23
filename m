From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw-wayland-minecraft: update to glfw 3.4
Date: Tue, 23 Apr 2024 18:56:25 +0000
Message-ID: <306264.c2073201098@nixpkgs.nixlore.dev>
In-Reply-To: <306264@nixpkgs.nixlore.dev>
References: <306264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306264#issuecomment-2073201098
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I'm not sure if it's a good idea to patch unconditionally or conditionally on the glfw package, rather than a separated glfw-wayland-minecraft

+1. with `glfw-wayland` being dropped in #293296 and `prismlauncher` being the only real consumer of this, it'd make perfect sense imo

edit: using this in the standard `glfw` package would also allow for us to drop the `withWaylandGLFW` override from `prismlauncher` entirely, making wayland support a default
