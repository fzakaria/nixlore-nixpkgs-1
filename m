From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.oomd: set the memory pressure thresholds as mkDefault
Date: Fri, 16 Feb 2024 09:35:30 +0000
Message-ID: <289107.c1948043787@nixpkgs.nixlore.dev>
In-Reply-To: <289107@nixpkgs.nixlore.dev>
References: <289107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289107#issuecomment-1948043787
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsure how to change the slice defaults to be overridable, that should probably be a later conversation.

I think the best way is by adding `systemd.user.slices`.
