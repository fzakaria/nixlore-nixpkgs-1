From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: 1.5.28 -> 1.5.29
Date: Sun, 18 Feb 2024 22:14:09 +0000
Message-ID: <277423.rc1493858414@nixpkgs.nixlore.dev>
In-Reply-To: <277423.patch.ee063453f4b6@nixpkgs.nixlore.dev>
References: <277423@nixpkgs.nixlore.dev> <277423.patch.ee063453f4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277423#discussion_r1493858414
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix

Looks like this version [enabled Wayland by default](https://github.com/ibus/ibus/commit/494448b78511e306089ea172993910295e654219). We should do it as well.
