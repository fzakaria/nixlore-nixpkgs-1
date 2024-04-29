From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Mark ppc64 w/ ELFv2 as unsupported
Date: Mon, 29 Apr 2024 15:49:49 +0000
Message-ID: <295906.c2083087619@nixpkgs.nixlore.dev>
In-Reply-To: <295906@nixpkgs.nixlore.dev>
References: <295906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295906#issuecomment-2083087619
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the capacity / willpower to debug this much more for now, let's just try marking this as unsupported. I'm also switching the ELFv2 patch from the Void version to the Adélie one, just to track the upstream of this more closely.
