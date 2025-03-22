From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Sat, 22 Mar 2025 10:01:12 +0000
Message-ID: <377785.c2745190771@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2745190771
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I rebased your PR on top of current master which contains `cusparselt`

pushed two more commits:
- bde2ebefd2ec3e51c55102b8cf1f26031e0cfd15 adding `cusparselt` to `buildInputs`
- b6f5494302b2eb865c3a9b5635547c99ec2563f8 adding `10.0` to `supportedTorchCudaCapabilities`

with these changes, the `torch` and `torch-bin` builds successfully on my machine
