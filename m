From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Thu, 03 Apr 2025 19:55:45 +0000
Message-ID: <395817.c2776785035@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2776785035
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So why do we not want to wrap cosmic-comp with Xwayland, requiring Xwayland to be globally, but we do want to wrap COSMIC apps with the icon paths rather than requiring them to be globally installed? Shouldn't we at least be consistent?

The [rationale from the original module](https://github.com/lilyinstarlight/nixos-cosmic/blob/cd185ca7ed5fc0ad766370abc48294abe36dec52/nixos/cosmic/module.nix#L63) (the relevant comment of which was for some reason removed during the upstreaming) says that disabling XWayland in the package is to avoid PATH pollution of system action keybinds
