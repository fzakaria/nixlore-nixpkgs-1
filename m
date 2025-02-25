From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: set C++ std to 17 to fix building with icu4c-76.1
Date: Tue, 25 Feb 2025 09:03:45 +0000
Message-ID: <384606.c2681209914@nixpkgs.nixlore.dev>
In-Reply-To: <384606@nixpkgs.nixlore.dev>
References: <384606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384606#issuecomment-2681209914
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@caffeine01 are you sure you're not mixing up the nixos-unstable and master branch? The pr I linked is now in nixos-unstable, if you update your system again, cxxopts should build and this pr shouldn't be needed
