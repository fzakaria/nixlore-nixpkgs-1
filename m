From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Thu, 04 Apr 2024 09:30:40 +0000
Message-ID: <284010.c2036672102@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2036672102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried with Nix on Ubuntu 24.04 now and it builds fine, but crashes on launch due to vulkan driver stuff (with both X11 and Wayland backends). Given that it works fine on NixOS I don't consider this a blocker though (assuming darwin is fine).

This is a common problem, you probably can work around this with nixGL
