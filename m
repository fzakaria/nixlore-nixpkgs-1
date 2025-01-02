From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 02 Jan 2025 16:03:25 +0000
Message-ID: <367695.c2568005436@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2568005436
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
buildPhase completed in 4 hours 14 minutes 1 seconds
6 files compressed : 21.32% (  2.71 GiB =>    592 MiB)                       >  9%
2.8G    /nix/store/7k46m8g67w3if6yvkbal11l0rpszw95s-unpack-composable_kernel/lib
```

Still much larger without separate compression step, iirc hydra limit is 3G so barely acceptable?
