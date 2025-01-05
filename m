From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add an extraPackages option
Date: Sun, 05 Jan 2025 16:11:52 +0000
Message-ID: <371084.r2530927795@nixpkgs.nixlore.dev>
In-Reply-To: <371084@nixpkgs.nixlore.dev>
References: <371084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371084#pullrequestreview-2530927795
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do add everything from `environment.systemPackages` here already.
I'm a little hesitant to change that because of the potential fallout for people, but I'd very much prefer to have one of `extraPackages` or systemPackages for that.
