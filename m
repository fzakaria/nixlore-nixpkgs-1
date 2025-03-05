From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_32-bin, electron-chromedriver_32: 32.3.2 -> 32.3.3
Date: Wed, 05 Mar 2025 11:55:47 +0000
Message-ID: <387264.r2660889921@nixpkgs.nixlore.dev>
In-Reply-To: <387264@nixpkgs.nixlore.dev>
References: <387264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387264#pullrequestreview-2660889921
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting a build error on electron_35 on aarch64-linux:
```
                                                                                                                                                                       >
Did you mean "use_qt5"?

The variable "use_qt" was set as a build argument
but never appeared in a declare_args() block in any buildfile.

To view all possible args, run "gn args --list <out_dir>"

The build continued as if that argument was unspecified.

Done. Made 24716 targets from 3963 files in 6205ms
WARNING
Found gn WARNING, exiting nix build
```
Thank you so much for taking care of the updates
