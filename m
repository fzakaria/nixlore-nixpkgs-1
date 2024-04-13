From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Discover-overlay: init at 0.7.0
Date: Sat, 13 Apr 2024 00:38:45 +0000
Message-ID: <295938.c2052730783@nixpkgs.nixlore.dev>
In-Reply-To: <295938@nixpkgs.nixlore.dev>
References: <295938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295938#issuecomment-2052730783
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, after seeing the darwin failure - I guess this is only meant for Linux, can we set `meta.platforms` to `lib.platforms.linux`? I can merge directly after.
