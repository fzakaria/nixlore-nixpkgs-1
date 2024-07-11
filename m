From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_5.llvm: python 3.12 fix
Date: Thu, 11 Jul 2024 11:05:46 +0000
Message-ID: <326124.c2222644720@nixpkgs.nixlore.dev>
In-Reply-To: <326124@nixpkgs.nixlore.dev>
References: <326124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326124#issuecomment-2222644720
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, I kept seeing a memory leak that ballooned my ram until my computer froze when trying to nixpkgs-review...

The solution I found for ram problem during nix builds with nixpkgs-review is to lower the max-jobs number. For 16 cores, I settled with 3 cores. Yes, that low. (And also enable swap to disk.)
