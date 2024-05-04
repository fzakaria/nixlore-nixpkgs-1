From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.11] opentofu: 1.6.2 -> 1.7.0
Date: Sat, 04 May 2024 10:59:17 +0000
Message-ID: <308579.c2094120059@nixpkgs.nixlore.dev>
In-Reply-To: <308579@nixpkgs.nixlore.dev>
References: <308579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308579#issuecomment-2094120059
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'd rather we avoided feature-releases for the stable branch, even if you "don't spot any" breaking changes. New features can easily introduce new bugs and quirks, and people use the stable branch for stability.
