From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network stopped working after switching from unstable to 23.11
Date: Sat, 01 Jun 2024 23:17:48 +0000
Message-ID: <287207.c2143624517@nixpkgs.nixlore.dev>
In-Reply-To: <287207@nixpkgs.nixlore.dev>
References: <287207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287207#issuecomment-2143624517
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks, are any of you using mullvad, or maybe just a vpn service generally? That's what broke this for me. 

Big ➕ on @Titaniumtown's comment, not being able to fix this by rolling back was rough. I know of at least one package installed by nix (`dropboxd`) that self-updates silently, and I wonder if that's why rollbacks don't work (see https://github.com/NixOS/nixpkgs/issues/314694). Maybe we can tag packages that do this, and have a config flag like `allowUnfree` to opt in.
