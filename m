From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Sat, 04 Nov 2023 15:11:20 +0000
Message-ID: <265358.c1793471451@nixpkgs.nixlore.dev>
In-Reply-To: <265358@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#issuecomment-1793471451
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You make a good point that the PAM approach is actually not specific to Sway at all, so probably shouldn't live in the Sway module.  Since it's one line of config, maybe it's not necessary to have an option at all, and instead it could just be documented somewhere (wiki?) (with clear explanations of the security implications, of course!).
