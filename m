From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix partNum calculation
Date: Fri, 14 Mar 2025 09:50:39 +0000
Message-ID: <389087.r2685000516@nixpkgs.nixlore.dev>
In-Reply-To: <389087@nixpkgs.nixlore.dev>
References: <389087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389087#pullrequestreview-2685000516
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I've been pinged for review here because I was the last person to touch the file. I only did so in an effort to normalize some of the image-building machinery as a preparation for the new nixos-rebuild build-image subcommand. 

I sadly don't run a raspberry pi or know enough about its quirks to meaningfully review this change. (And if I was I would look into why this is generically called "sd-image" but includes quite a bit of logic specifically for raspberry pi and whether we could replace some of that disk building logic with systemd-repart or at least make-disk-image.nix)
