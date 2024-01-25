From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-server-rust: fix failing build due to removed unstable rust feature
Date: Thu, 25 Jan 2024 22:17:00 +0000
Message-ID: <283864.r1844775917@nixpkgs.nixlore.dev>
In-Reply-To: <283864@nixpkgs.nixlore.dev>
References: <283864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283864#pullrequestreview-1844775917
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense, patch looks good, only thing is that I think the next version would be v0.12.3, not v1.12.3. 

It'll be quite nice when 0.12.3 comes out, we'll be able to clean up the derivation by not vendoring the lock file and remove the RUSTC_BOOTSTRAP hack.
