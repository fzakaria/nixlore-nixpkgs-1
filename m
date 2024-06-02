From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network stopped working after switching from unstable to 23.11
Date: Sun, 02 Jun 2024 00:38:16 +0000
Message-ID: <287207.c2143647142@nixpkgs.nixlore.dev>
In-Reply-To: <287207@nixpkgs.nixlore.dev>
References: <287207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287207#issuecomment-2143647142
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Titaniumtown yep that's what broke it for me. 

I lost my mind a bit debugging, but I eventually booted into rescue mode, commented out everything network-related in `configuration.nix`, and rebuilt. I then uncommented/rebuilt line-by-line until I lost connection again—it was definitely mullvad.
