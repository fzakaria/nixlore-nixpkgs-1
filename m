From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wivrn: fix cuda non-free exception
Date: Thu, 23 Jan 2025 04:08:21 +0000
Message-ID: <375327.c2608811776@nixpkgs.nixlore.dev>
In-Reply-To: <375327@nixpkgs.nixlore.dev>
References: <375327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375327#issuecomment-2608811776
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah wait, I think it's related to me importing the PR as a seperate flake input, rebuilding the package again (this time with the nixpkgs input pointing to this PR)

Edit:
Yep that's what it was! This time it doesn't error out when I connect the headset and it works usual with cuda support enabled 🎉
