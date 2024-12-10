From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/*: use pipewire by default
Date: Tue, 10 Dec 2024 09:30:38 +0000
Message-ID: <339209.c2530991832@nixpkgs.nixlore.dev>
In-Reply-To: <339209@nixpkgs.nixlore.dev>
References: <339209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339209#issuecomment-2530991832
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This completely breaks ALSA and is very hard to find out why.
I guess the problem is not really this change per-se, but the fact that just enabling the xserver this `graphical-desktop.nix` module gets pulled (enabling all sort of stuff). It should really be enabled only by selected desktop environments.
