From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv4: 4.7.0 -> 4.9.0
Date: Sun, 25 Feb 2024 19:29:07 +0000
Message-ID: <289994.rc1501882057@nixpkgs.nixlore.dev>
In-Reply-To: <289994.patch.b79beadd1e07@nixpkgs.nixlore.dev>
References: <289994@nixpkgs.nixlore.dev> <289994.patch.b79beadd1e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289994#discussion_r1501882057
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix

```

       >   Reason: tried: '/usr/local/lib/libopencv_calib3d.409.dylib' (no such file), '/usr/lib/libopencv_calib3d.409.dylib' (no such file, not in dyld cache)
```

I guess this only happens on darwin, shall we just ignore this
