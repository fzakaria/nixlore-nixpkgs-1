From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clevis: stage-1-init: /init: line 570: clevis: not found
Date: Sun, 23 Mar 2025 13:39:48 +0000
Message-ID: <389750.c2746218789@nixpkgs.nixlore.dev>
In-Reply-To: <389750@nixpkgs.nixlore.dev>
References: <389750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389750#issuecomment-2746218789
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last updated in November 2024, so given that both your generations above are fairly recent that's probably not it, unless you've used a very old nixos-unstable (or nixos-24.11 release) to build generation 144. This also makes Juliens theory of a reorganized bin directory inside clevis less likely IMO. (according to nvd, there's also no clevis upgrade between 144 and 145)

You are right, this was a wrong hypothesis based on the fact that I did not remember that we do not use the `clevis-luks-*` executables in initrd. I'm still investigating, but I do not have a good hypothesis right now.
