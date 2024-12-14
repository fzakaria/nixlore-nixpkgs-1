From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Sat, 14 Dec 2024 21:28:03 +0000
Message-ID: <361006.c2543349595@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2543349595
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, but  on unstable-small. 

```
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/3d58debbb538678cf297954e520d4a4ea3ff2e15?narHash=sha256-NctMbHnOGW8ESuJ3UO5wz4/HnQXhx55ENRLMOtyJY88%3D' (2024-12-08)
  → 'github:nixos/nixpkgs/b356fafe02dd1d01d58153ae02326268ed584a51?narHash=sha256-2if5elTeQl08PNfyr4QNT1f3UDfdkEL4OtqS6aOkBPY%3D' (2024-12-09)
```

This is the first time the error appears for me. ( Update build my nix configuration every 6 hours to update my flake.lock, on success). Since 2024-12-09 i run in this error.

But this is long after this ticket was created. I guess it has to do with build-box divergence which is crucial now 🤷‍♂️
(hope this helps)
