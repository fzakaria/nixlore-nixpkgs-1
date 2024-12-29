From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.34-17206-9d4ff13c2 -> 0.0.34-17265-418a99a62
Date: Sun, 29 Dec 2024 17:35:51 +0000
Message-ID: <368991.c2564792781@nixpkgs.nixlore.dev>
In-Reply-To: <368991@nixpkgs.nixlore.dev>
References: <368991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368991#issuecomment-2564792781
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm approving this, but I'm starting to get concerned about the closure size. It's 1.8GiB. I know we're pulling in Qt, but that still seems excessive...
