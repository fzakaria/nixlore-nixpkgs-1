From: "leonbreedt" <leonbreedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb build requires a lot more memory than before
Date: Wed, 05 Mar 2025 04:03:24 +0000
Message-ID: <305015.c2699748242@nixpkgs.nixlore.dev>
In-Reply-To: <305015@nixpkgs.nixlore.dev>
References: <305015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305015#issuecomment-2699748242
X-GitHub-Login: leonbreedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zoechi I tried reducing the cores, but as you suspected, the problem is just pushed around, eventually it runs out of disk space. I think I will just upgrade the internal SSD.
