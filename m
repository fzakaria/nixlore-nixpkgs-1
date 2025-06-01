From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libplacebo: fails to compile shader on vulkan
Date: Sun, 01 Jun 2025 12:42:29 +0000
Message-ID: <412382.c2927178423@nixpkgs.nixlore.dev>
In-Reply-To: <412382@nixpkgs.nixlore.dev>
References: <412382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412382#issuecomment-2927178423
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an easier workaround (for mpv at least) is to just add the option `gpu-context=wayland` to mpv
