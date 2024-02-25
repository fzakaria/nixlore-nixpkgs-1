From: "lap1nou" <lap1nou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pocl: init at 6.0
Date: Sun, 25 Feb 2024 15:55:03 +0000
Message-ID: <261736.c1962982161@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736#issuecomment-1962982161
X-GitHub-Login: lap1nou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and thank you for your work @jansol,

Any eta when this pkgs will be merged ? It seems needed for `hashcat` to work with my Intel CPU, I tested your package and I got the same error as you:
```
[2024-02-25 15:42:54.374418037]POCL: in fn POclCreateCommandQueue at line 104:
  |   GENERAL |  Created Command Queue 6 (0xa030a0) on device 0
[2024-02-25 15:42:54.374447544]POCL: in fn POclCreateContext at line 233:
  |   GENERAL |  Created Context 5 (0xa02f30)
[2024-02-25 15:42:54.374458980]POCL: in fn POclCreateCommandQueue at line 104:
  |   GENERAL |  Created Command Queue 7 (0xa04fb0) on device 0
[2024-02-25 15:42:55.415755454]POCL: in fn llvm_codegen at line 215:
  |   GENERAL |  Linking final module
/nix/store/2ab5740x0cy1d74qvbpl5s28qikmppl5-binutils-2.40/bin/ld: cannot find -lgcc: No such file or directory
/nix/store/2ab5740x0cy1d74qvbpl5s28qikmppl5-binutils-2.40/bin/ld: cannot find -lgcc_s: No such file or directory
error: linker command failed with exit code 1 (use -v to see invocation)
Final linking of kernel gpu_decompress failed.
```

Have you found a workaround or something maybe ?

Regards.
