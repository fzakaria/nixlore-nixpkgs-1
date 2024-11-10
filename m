From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warning if packages --upgrade cannot happen for the current nixOS version / channel
Date: Sun, 10 Nov 2024 20:43:17 +0000
Message-ID: <355018.c2466910837@nixpkgs.nixlore.dev>
In-Reply-To: <355018@nixpkgs.nixlore.dev>
References: <355018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355018#issuecomment-2466910837
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

misuzu, I think you missed OP's concern. It's not that they don't know how to upgrade, it's that it's easy to miss the outdated release warning that shows up at boot and we should consider adding the same warning to nixos-rebuild.
