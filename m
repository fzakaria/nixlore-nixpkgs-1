From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Wed, 05 Mar 2025 14:33:50 +0000
Message-ID: <375774.c2701121426@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#issuecomment-2701121426
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the list of packages not broken on master and broken on this PR:


| PACKAGE                                            | STATUS               | URL                                                                              |
| --------------------                               | -------------------- | --------------------                                                             |
| python312Packages.ax-platform                      | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.ax-platform.x86_64-linux/all |
| python312Packages.skytemple-ssb-debugger           | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.skytemple-ssb-debugger.x86_64-linux/all |
| python313Packages.compressai                       | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.compressai.x86_64-linux/all |
| python313Packages.skytemple-ssb-debugger           | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.skytemple-ssb-debugger.x86_64-linux/all |
| skytemple                                          | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/skytemple.x86_64-linux/all             |
| tuicam                                             | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/tuicam.x86_64-linux/all                |

I don't know if it's worthy to check, especially for python packages that succeeds on one version of python and failed on another (looks like spurious tests)
