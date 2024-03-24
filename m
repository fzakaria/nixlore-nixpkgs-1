From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Sun, 24 Mar 2024 13:11:40 +0000
Message-ID: <287846.c2016805831@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-2016805831
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NAR-size reported by `nix-tree` is orders of magnitude larger (3.69 GiB instead of 684 MB):
```
┌────────────────────────────┬────────────────────────────┬────────────────────────────┐
│                            │composable_kernel-6 3.69 GiB│                            │
│                            │                            │                            │
└────────────────────────────┴────────────────────────────┴────────────────────────────┘
/nix/store/sfybgqj64vhgp386fd3xw0fkjx0wvzwf-composable_kernel-6.0.2                     
NAR Size: 3.69 GiB | Closure Size: 3.69 GiB | Added Size: 3.69 GiB                      
Immediate Parents: -                                                                    
```
