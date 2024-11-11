From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot sign in to proton-pass application
Date: Mon, 11 Nov 2024 13:01:08 +0000
Message-ID: <355095.c2468126648@nixpkgs.nixlore.dev>
In-Reply-To: <355095@nixpkgs.nixlore.dev>
References: <355095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355095#issuecomment-2468126648
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @LinuxMason, I'm not actually a maintainer of the package, see https://github.com/NixOS/nixpkgs/blob/56824b3e3511e3f5b1524c54034cc6c6e7a45d93/pkgs/by-name/pr/proton-pass/package.nix#L57-L61

@luftmensch-luftmensch, @massimogengarelli, @sebtm, I [made a simple PR to update to the latest version](https://github.com/NixOS/nixpkgs/pull/355197) but the updated version in my `result` folder gives the same ["Your session could not be resumed."](https://github.com/ProtonMail/WebClients/blob/049428c497b2997241bad266d22f6354b3cea790/packages/pass/lib/auth/service.ts#L218) error message.

Anyway, I don't use the desktop app, I just use the browser extension.
