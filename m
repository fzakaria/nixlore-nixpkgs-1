From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pamixer
Date: Thu, 20 Feb 2025 22:14:43 +0000
Message-ID: <383727.c2672811143@nixpkgs.nixlore.dev>
In-Reply-To: <383727@nixpkgs.nixlore.dev>
References: <383727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383727#issuecomment-2672811143
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to actually be an issue with cxxopts, which is a dependency of pamixer
