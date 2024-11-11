From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Mon, 11 Nov 2024 13:11:41 +0000
Message-ID: <354969.c2468147581@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#issuecomment-2468147581
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kaleocheng i don't know how to test with my AMD GPU

i have tried several things, but i always end up with this kind of message

```txt
nov. 11 11:25:25 framework-16 ollama[2510]: time=2024-11-11T11:25:25.296+01:00 level=INFO source=amd_linux.go:296 msg="unsupported Radeon iGPU detected skipping" id=1 total="512.0 MiB"
nov. 11 11:25:25 framework-16 ollama[2510]: time=2024-11-11T11:25:25.296+01:00 level=INFO source=amd_linux.go:399 msg="no compatible amdgpu devices detected"
nov. 11 11:25:25 framework-16 ollama[2510]: time=2024-11-11T11:25:25.296+01:00 level=INFO source=gpu.go:386 msg="no compatible GPUs were discovered"
```

either with this PR branch nor with the nixpkgs-unstable branch, so this PR doesn't seems to improve or degrade the GPU support

the purpose of this PR is to upgrade, not to fix GPU support, so i think this is good =)
