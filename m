From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nvidia-ml-py: fix and improve test
Date: Wed, 16 Oct 2024 14:32:17 +0000
Message-ID: <348997.r2372698181@nixpkgs.nixlore.dev>
In-Reply-To: <348997@nixpkgs.nixlore.dev>
References: <348997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348997#pullrequestreview-2372698181
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ nix build github:GaetanLepage/nixpkgs/nvidia-ml-py#python3Packages.nvidia-ml-py.tests.tester-nvmlInit.gpuCheck -L
test-cuda> Driver Version: 560.35.03
test-cuda> Device 0 : NVIDIA GeForce RTX 3090
```

🎉

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
