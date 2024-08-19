From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] nixos/ipu6: Don't build out-of-tree driver for kernels that have it
Date: Mon, 19 Aug 2024 19:04:34 +0000
Message-ID: <332240.c2297247134@nixpkgs.nixlore.dev>
In-Reply-To: <332240@nixpkgs.nixlore.dev>
References: <332240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332240#issuecomment-2297247134
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Camera does not work in any case (at least for me) but without this patch we'd be getting following errors on build-time, no?
```
     error: A definition for option `boot.extraModulePackages."[definition 3-entry 1]"' is not of type `package'. Definition values:
       - In `/nix/store/wbqb2mw5kmh9bf04aqbd84c3j6a280h8-source/nixos/modules/hardware/video/webcam/ipu6.nix': null
```
I assume for the newer kernels the package will be not there.
