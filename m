From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 11:53:02 +0000
Message-ID: <310343.c2105691641@nixpkgs.nixlore.dev>
In-Reply-To: <310343@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#issuecomment-2105691641
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out that [gotools](https://github.com/felberj/gotools) doesn't build with Ghidra 11 and there seems to be no fork containing a fix. As the patch required to fix this (oneline change) would not be unique to Nixpkgs and I have no interest in this plugin, I'm going to remove it.
