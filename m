From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Sun, 17 Mar 2024 08:30:34 +0000
Message-ID: <293296.c2002361453@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2002361453
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering how I could make it run in Wayland instead of XWayland

try overriding prism with `glfw-wayland` (i.e., `prismlauncher.override { glfw = pkgs.glfw-wayland; }`) and enabling native glfw in your instance's settings

we could just remove this package and give `glfw` wayland support, though
