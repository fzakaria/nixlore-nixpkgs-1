From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Tue, 06 Aug 2024 17:54:11 +0000
Message-ID: <332733.c2271836142@nixpkgs.nixlore.dev>
In-Reply-To: <332733@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#issuecomment-2271836142
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the point? Can't you define a shell alias?

This is most likely needed for the same reason as other Electron/Chromium apps. They're wrapped, and you can't pass arguments to the wrapped binary through the shell, as they'd be sent to the wrapper program instead.

There is a precedent to doing this with [`google-chrome`](https://github.com/NixOS/nixpkgs/blob/d1cde1b920d23f351d0760c940726042765644a8/pkgs/by-name/go/google-chrome/package.nix#L53).
