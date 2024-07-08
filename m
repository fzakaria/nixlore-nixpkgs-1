From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Bring back feature detection based on enabled drivers
Date: Mon, 08 Jul 2024 07:16:18 +0000
Message-ID: <325449.c2213216883@nixpkgs.nixlore.dev>
In-Reply-To: <325449@nixpkgs.nixlore.dev>
References: <325449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325449#issuecomment-2213216883
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this seems like what we do in Jovian for a similar package. Here's how I changed that: https://github.com/Jovian-Experiments/Jovian-NixOS/blob/development/pkgs/mesa-radv-jupiter/default.nix
