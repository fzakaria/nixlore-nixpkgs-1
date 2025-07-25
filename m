From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt6-sip: 13.8.0 -> 13.10.2
Date: Fri, 25 Jul 2025 07:41:43 +0000
Message-ID: <424421.c3116758630@nixpkgs.nixlore.dev>
In-Reply-To: <424421@nixpkgs.nixlore.dev>
References: <424421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424421#issuecomment-3116758630
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this commit on master and ran nixpkgs-review, then compared with the output of your `hydra-build-status.py` script @imincik. Here is the list of packages that fails with this cherry-picked commit and not on master:


| PACKAGE                                            | STATUS               | URL                                                                              |
| --------------------                               | -------------------- | --------------------                                                             |
| calibre                                            | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/calibre.x86_64-linux/all               |
| exhibit                                            | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/exhibit.x86_64-linux/all               |
| f3d                                                | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/f3d.x86_64-linux/all                   |
| f3d_egl                                            | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/f3d_egl.x86_64-linux/all               |
| openusd                                            | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/openusd.x86_64-linux/all               |
| python312Packages.f3d                              | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.f3d.x86_64-linux/all |
| python312Packages.f3d_egl                          | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.f3d_egl.x86_64-linux/all |
| python312Packages.qscintilla-qt6                   | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.qscintilla-qt6.x86_64-linux/all |
| python313Packages.f3d                              | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.f3d.x86_64-linux/all |
| python313Packages.f3d_egl                          | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.f3d_egl.x86_64-linux/all |
| python313Packages.qscintilla-qt6                   | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.qscintilla-qt6.x86_64-linux/all |
| unbook                                             | Succeeded            | https://hydra.nixos.org/job/nixpkgs/trunk/unbook.x86_64-linux/all                |

These are (probable) packages that need fixing.
