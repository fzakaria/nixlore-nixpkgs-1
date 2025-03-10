From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.simplekv: fix inputs
Date: Mon, 10 Mar 2025 14:57:00 +0000
Message-ID: <388393.c2710883467@nixpkgs.nixlore.dev>
In-Reply-To: <388393@nixpkgs.nixlore.dev>
References: <388393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388393#issuecomment-2710883467
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I misunderstood `optional-dependencies`, but most of my point still stands. The hard work is left to be done (figuring out what imports this library requires and mapping them into `optional-dependencies` as groups.)
