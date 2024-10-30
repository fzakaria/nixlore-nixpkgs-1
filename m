From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Wed, 30 Oct 2024 13:30:09 +0000
Message-ID: <341219.c2447166335@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2447166335
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 that was with the old packaged runtime. We're talking about a diff of ~200MiB here which is like, what, half an electron app?

Interestingly though my system closure is actually *smaller* by half a gig with `steam-small` from https://github.com/NixOS/nixpkgs/pull/352004:

```
decimate: /nix/store/hnw99xcq2y4jsqh8k3ag9flkdrbn9xys-nixos-system-HEPHAISTOS-24.11pre-git      21.5G
undecimate: /nix/store/n8djjn7mzaha6dz3s0qkj9r4s6q6gyyn-nixos-system-HEPHAISTOS-24.11pre-git    20.9G
```

I can't explain why that is though. The decimated steam has a smaller closure but somehow it's shared less with the rest of my closure.
