From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bruno` does not start correctly on nixos-23.11
Date: Tue, 02 Apr 2024 13:56:38 +0000
Message-ID: <300885.c2032115447@nixpkgs.nixlore.dev>
In-Reply-To: <300885@nixpkgs.nixlore.dev>
References: <300885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300885#issuecomment-2032115447
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it replicate on unstable?
```
nix shell nixpkgs/nixos-unstable#bruno
```

My hypothesis is that's a issue with Electron
