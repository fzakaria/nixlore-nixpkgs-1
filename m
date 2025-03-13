From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Thu, 13 Mar 2025 14:35:08 +0000
Message-ID: <388463.c2721486841@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2721486841
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd keep them separate, ordered after the commit for dovecot. (also it would eval, just not build, right?)

Sounds good, and yeah I think you're right - it would still eval.

> Huh, does it? Both of them built for me. I'll have to compare your branch to mine.

Had a typo in `all-packages.nix` which pointed `dovecot_2_4` to `2_3.nix`, woops 😅 
I'll fix that later today
