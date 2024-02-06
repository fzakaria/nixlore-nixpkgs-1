From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add support for XDP setups
Date: Tue, 06 Feb 2024 12:41:26 +0000
Message-ID: <286596.c1929445655@nixpkgs.nixlore.dev>
In-Reply-To: <286596@nixpkgs.nixlore.dev>
References: <286596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286596#issuecomment-1929445655
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should introduce an explicit option that turns off configuration checks, and this option would default to `cfg.keyFiles == [] && !withXDP` currently.
