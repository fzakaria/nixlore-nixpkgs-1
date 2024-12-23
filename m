From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport 24.11]: nickel: 1.8.0 -> 1.9.1
Date: Mon, 23 Dec 2024 09:09:43 +0000
Message-ID: <367328.c2559261043@nixpkgs.nixlore.dev>
In-Reply-To: <367328@nixpkgs.nixlore.dev>
References: <367328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367328#issuecomment-2559261043
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this really be backported?

On one hand you're absolutely right, on the other are we not responsible for keeping backwards compatibility of upstream software.
Backporting to 24.05? Probably no. Backporting to 24.11? IMO yes.

If the software vendor cannot keep their backwards compatibility, that's not our problem, IMO,... at least not for software like this. Kernel, bootloader and such things are another topic, but this is not mission-critical software for nix/nixpkgs, so I'd say lets backport.
