From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.libpwquality: fix build
Date: Sat, 23 Nov 2024 10:17:33 +0000
Message-ID: <355674.c2495428459@nixpkgs.nixlore.dev>
In-Reply-To: <355674@nixpkgs.nixlore.dev>
References: <355674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355674#issuecomment-2495428459
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's about ~25000 rebuilds! Probably need to do some conditional patches for now, or retarget staging?
