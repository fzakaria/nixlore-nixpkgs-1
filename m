From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh PasswordAuthentication should default to "false"
Date: Fri, 08 Mar 2024 05:47:23 +0000
Message-ID: <279808.c1985076426@nixpkgs.nixlore.dev>
In-Reply-To: <279808@nixpkgs.nixlore.dev>
References: <279808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279808#issuecomment-1985076426
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug tracking a "hardened" ssh profile is #193407 .

Would it be safe to update some of these defaults on a `system.stateVersion` change? Then it's only new installs and people who know what they're doing who would be getting the new default.
