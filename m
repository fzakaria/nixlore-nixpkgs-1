From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] android-studio-full: init
Date: Thu, 06 Jun 2024 18:28:28 +0000
Message-ID: <315233.c2153147034@nixpkgs.nixlore.dev>
In-Reply-To: <315233@nixpkgs.nixlore.dev>
References: <315233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315233#issuecomment-2153147034
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A user on the Discord had a problem running the emulator from Android Studio, and it required the unnecessarily complicated solution of instantiating androidenv separately and writing out the local.properties with sdk.dir set. It was so close that I realized we could just wrap it and get the best of both worlds.

It's 100% worth observing how newbies to Nix use our stuff. After a couple hours of going back and forth, the use case was glaringly obvious.
