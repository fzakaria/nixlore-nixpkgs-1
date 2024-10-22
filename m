From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add "nvidia" to services.xserver.videoDrivers
Date: Tue, 22 Oct 2024 09:37:50 +0000
Message-ID: <344174.c2428786924@nixpkgs.nixlore.dev>
In-Reply-To: <344174@nixpkgs.nixlore.dev>
References: <344174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344174#issuecomment-2428786924
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I got it with `services.xserver.videoDrivers = [ "modesetting" "nvidia" ]`, nvidia-container-toolkit works as well now.

> sorry for the graphical environment breakage

It's okay, I am running unstable for this reason, catching things early.
