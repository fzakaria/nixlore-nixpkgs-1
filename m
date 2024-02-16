From: "ScatteredRay" <ScatteredRay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Fri, 16 Feb 2024 17:15:48 +0000
Message-ID: <287846.c1948931541@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-1948931541
X-GitHub-Login: ScatteredRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. Rocprofiler seems to be building now with stdenv gcc.. want to get ot building with the same the rocm-llvm stdenv, but running into a few conflicts. I'm not certain, but I think it's basically running into this issue: #192459  but with the rocm-llvm
