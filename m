From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restrict-suid-sgid: init
Date: Tue, 10 Jun 2025 15:30:44 +0000
Message-ID: <415579.c2959728399@nixpkgs.nixlore.dev>
In-Reply-To: <415579@nixpkgs.nixlore.dev>
References: <415579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415579#issuecomment-2959728399
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We cannot just assign the drop in or the configs in there lower priority or use some lower default? 😅

see the linked issue in systemd. drop-in will always have higher priority than the unit itself, and systemd does not (yet) support setting a global default for RestrictSUIDSGID that is "weaker" than units themselves.
