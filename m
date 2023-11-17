From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules: 3.13 -> 4.6
Date: Fri, 17 Nov 2023 18:35:16 +0000
Message-ID: <267989.c1816906982@nixpkgs.nixlore.dev>
In-Reply-To: <267989@nixpkgs.nixlore.dev>
References: <267989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267989#issuecomment-1816906982
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the external deps are only used for this one package and built statically, I just included them in the `package.nix`.
