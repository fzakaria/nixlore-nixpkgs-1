From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs#kmail fails to launch -- The Email program encountered a fatal error and will terminate now. The error was: Unable to obtain agent type ''.
Date: Fri, 22 Mar 2024 10:37:17 +0000
Message-ID: <266565.c2014805425@nixpkgs.nixlore.dev>
In-Reply-To: <266565@nixpkgs.nixlore.dev>
References: <266565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266565#issuecomment-2014805425
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-unstable` doesn't have the fix yet, and you need to also install `kdepim-runtime`.
