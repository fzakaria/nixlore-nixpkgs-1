From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.11.18.00 -> 2024.12.09.00
Date: Thu, 19 Dec 2024 12:32:59 +0000
Message-ID: <362234.c2553708344@nixpkgs.nixlore.dev>
In-Reply-To: <362234@nixpkgs.nixlore.dev>
References: <362234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362234#issuecomment-2553708344
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I noticed that the following fail on `staging-next`:

```
  /nix/store/8nvvx9g1rmfvb6vq92hxh92gj30j09b2-wangle-2024.11.18.00.drv
  /nix/store/b3ik8cp0j2srhzp3cbar6p5b2nnc7s4y-fbthrift-2024.11.18.00.drv
  /nix/store/vmpmjasv915qrsgigzdff6fz5x4gi6zi-fb303-2024.11.18.00.drv
  /nix/store/s4bm3k2qibk742rs7j191m0yc36sbphl-edencommon-2024.11.18.00.drv
  /nix/store/4jjx3q9ys3a2pdnmmh1md87smg9dlj8b-watchman-2024.11.18.00.drv
```

Which is currently being worked on at:

- https://github.com/NixOS/nixpkgs/pull/361878

Perhaps we should merge the update to these packages to `staging-next`, and the rest will wait for the next `staging` cycle? Or perhaps we can merge them all to `staging-next` now? CC @vcunat .
