From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granted: remove withFish flag completely
Date: Tue, 04 Mar 2025 14:57:05 +0000
Message-ID: <387013.c2697929614@nixpkgs.nixlore.dev>
In-Reply-To: <387013@nixpkgs.nixlore.dev>
References: <387013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387013#issuecomment-2697929614
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I think the suggestion to remove the explicit `fish` reference and use `/usr/bin/env fish` is better.

I was typing my review, when you replied :)

Anyways, AFAIK, `/usr/bin/env` is not available inside Nix sandbox.

EDIT: There's this solution I see, but I am not sure if this would work
https://github.com/NixOS/nixpkgs/blob/54b00bec76d293957b455fa6c2b79441f90eef60/pkgs/development/interpreters/lfe/generic-builder.nix#L107
