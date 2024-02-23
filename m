From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] clash-{nyanpasu,verge-rev}: init
Date: Fri, 23 Feb 2024 17:49:43 +0000
Message-ID: <281360.c1961749509@nixpkgs.nixlore.dev>
In-Reply-To: <281360@nixpkgs.nixlore.dev>
References: <281360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281360#issuecomment-1961749509
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK it's using pnpm, which I've heard Nix isn't good at.

uff yeah you are right. I'm not sure what I find uglier using that cursed pnpm fetcher (like the pot package does) or repackging deb files of foss software (this also has actual disadvantages like libs getting installed more often and security updates getting harder if they are possible at all). There also is https://github.com/NixOS/GSoC/blob/main/ideas/2024.md#nixpkgs-pnpm-tooling but it will take a few more month to exist if it ends up existing at all.
