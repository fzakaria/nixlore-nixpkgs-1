From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking bug for code-cursor 0.45.14 -> current
Date: Wed, 26 Mar 2025 19:20:09 +0000
Message-ID: <392555.c2755521028@nixpkgs.nixlore.dev>
In-Reply-To: <392555@nixpkgs.nixlore.dev>
References: <392555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392555#issuecomment-2755521028
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmm1 since we're stalled due to the split versions, I tried setting up the derivation to use 0.47.8. But those URLs return 403 (forbidden). This will prevent us from shipping cursor on nixpkgs (see https://forum.cursor.com/t/please-please-please-dont-delete-old-versions-immediately-on-update/27835)

Can you talk with your team and see if we'll be able to access those older releases?

P.S. Nix and NixOS are designed so you can define a system and get the same result every time even on different machines. (See https://nixos.org/) If older stable releases become unavailable every time there's an update, it's not going to work here.
