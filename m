From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: apply eventfd free patch
Date: Tue, 14 Jan 2025 11:01:11 +0000
Message-ID: <373692.c2589617723@nixpkgs.nixlore.dev>
In-Reply-To: <373692@nixpkgs.nixlore.dev>
References: <373692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373692#issuecomment-2589617723
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We absolutely cannot eat a curl rebuild this far into the staging cycle.

Fair if it's that far in the build process. When is the next staging merge scheduled?

I think the curl 8.11.1 upgrade is going to cause a lot of headaches given our experience in CI after the channel update in nixos-24.11. Arch Linux maintainers ran into the same issue with pacman after updating curl.
