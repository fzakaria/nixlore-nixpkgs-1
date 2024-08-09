From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pygeoip: drop
Date: Fri, 09 Aug 2024 22:28:49 +0000
Message-ID: <330509.c2278830367@nixpkgs.nixlore.dev>
In-Reply-To: <330509@nixpkgs.nixlore.dev>
References: <330509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330509#issuecomment-2278830367
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems reasonable but it’d probably be best to split out the substantive `sopel` changes into another PR, as they don’t seem necessary to drop this package and I’m not entirely sure how we should handle the circular dependency here.
