From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Mon, 04 Dec 2023 17:14:38 +0000
Message-ID: <268618.c1839105970@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1839105970
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you forget to do the package rename in the module system?

```

       error: undefined variable 'ipu6ep-camera-bin'

       at /nix/store/h9xyh49h3p7f6vicblc09pahpwrq721g-nixpkgs-src/nixos/modules/hardware/video/webcam/ipu6.nix:34:46:

           33|       ++ optional (cfg.platform == "ipu6") ipu6-camera-bin
           34|       ++ optional (cfg.platform == "ipu6ep") ipu6ep-camera-bin;
             |                                              ^
           35|
```
