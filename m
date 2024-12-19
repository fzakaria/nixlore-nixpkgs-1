From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Thu, 19 Dec 2024 12:21:24 +0000
Message-ID: <362132.c2553661189@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2553661189
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welll, the investigation was short in the end. The scripted networking module itself is injecting the nettools implementation: https://github.com/NinjaTrappeur/nixpkgs/blob/19c83324c46824258270a6f4f16783b2439819c5/nixos/modules/tasks/network-interfaces.nix#L1429

Meaning, we can expect most NixOS users to use this implementation.
