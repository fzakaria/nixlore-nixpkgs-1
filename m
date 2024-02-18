From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openobserve: 0.7.2 -> 0.8.1
Date: Sun, 18 Feb 2024 09:52:22 +0000
Message-ID: <289522.c1951059249@nixpkgs.nixlore.dev>
In-Reply-To: <289522@nixpkgs.nixlore.dev>
References: <289522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289522#issuecomment-1951059249
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright here is what I suggest for the next step for openobserve.
0.8.2-rc.1 has just been released, it's probably going to be released in a couple of days. I'm going to wait for that (I'm being lazy I know), and then push an update to my PR.
I'm wondering if we can just fix the apple_sdk_11_0 in the package.nix file for now. I've pushed that change to my branch and will test that when 0.8.2 comes about.
