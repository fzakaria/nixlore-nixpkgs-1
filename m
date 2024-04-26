From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glfw-wayland-minecraft: drop
Date: Fri, 26 Apr 2024 15:56:14 +0000
Message-ID: <306827.c2079664613@nixpkgs.nixlore.dev>
In-Reply-To: <306827@nixpkgs.nixlore.dev>
References: <306827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306827#issuecomment-2079664613
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GLFW 3.4 shipped in glfw3 works fine in Minecraft.

It does not for me (KDE wayland). It starts fine but easily break on some events, see https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2002562523 and also #306264
