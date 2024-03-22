From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Fri, 22 Mar 2024 12:51:05 +0000
Message-ID: <287846.r1954713348@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#pullrequestreview-1954713348
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Didn’t build all of this, but ran the OpenCL and rocm-smi tests. LGTM from me.
```bash
eval $(nix-build -A rocmPackages.clr.icd.impureTests.rocm-smi)
eval $(nix-build -A rocmPackages.clr.icd.impureTests.opencl-example)
```

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
