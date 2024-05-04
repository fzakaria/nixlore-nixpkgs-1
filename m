From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system instability after `nixos-rebuild switch` on `nixos-unstable`
Date: Sat, 04 May 2024 07:43:46 +0000
Message-ID: <308925.c2094066780@nixpkgs.nixlore.dev>
In-Reply-To: <308925@nixpkgs.nixlore.dev>
References: <308925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308925#issuecomment-2094066780
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And should be handled by using `nixos-rebuild boot` (not `switch`) and then rebooting
