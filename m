From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spell checking broken in Tuba 0.6.3
Date: Wed, 13 Mar 2024 20:23:32 +0000
Message-ID: <295026.c1995675091@nixpkgs.nixlore.dev>
In-Reply-To: <295026@nixpkgs.nixlore.dev>
References: <295026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295026#issuecomment-1995675091
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that adding `hunspellDicts.en_US` to `environment.systemPackages` in my nixos config fixed the issue. Thx <3 I feel like this should be better documented in NixOS (not that that's on you per se).
