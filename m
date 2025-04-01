From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rdbtools: init at 0.1.15
Date: Tue, 01 Apr 2025 16:01:18 +0000
Message-ID: <393135.c2769861650@nixpkgs.nixlore.dev>
In-Reply-To: <393135@nixpkgs.nixlore.dev>
References: <393135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393135#issuecomment-2769861650
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the `resp-app` build, by not overriding the list of patches blindly, instead appending if patches are already present.
