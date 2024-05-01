From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama fails to detect amd gpu
Date: Wed, 01 May 2024 14:00:19 +0000
Message-ID: <308206.c2088506873@nixpkgs.nixlore.dev>
In-Reply-To: <308206@nixpkgs.nixlore.dev>
References: <308206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308206#issuecomment-2088506873
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

detects my rx7800xt but says that it's not supported, it legit worked like a week ago
```
May 01 15:59:16 blahaj ollama[113235]: time=2024-05-01T15:59:16.107+02:00 level=INFO source=amd_linux.go:88 msg="detected amdgpu versions [gfx1101]"
May 01 15:59:16 blahaj ollama[113235]: time=2024-05-01T15:59:16.111+02:00 level=WARN source=amd_linux.go:114 msg="amdgpu [0] gfx1101 is not supported by /tmp/ollama195296697/rocm []"
May 01 15:59:16 blahaj ollama[113235]: time=2024-05-01T15:59:16.111+02:00 level=WARN source=amd_linux.go:116 msg="See https://github.com/ollama/ollama/blob/main/docs/troubleshooting.md for HSA_OVERRIDE_GFX_VERSION usage"
May 01 15:59:16 blahaj ollama[113235]: time=2024-05-01T15:59:16.111+02:00 level=INFO source=amd_linux.go:127 msg="all detected amdgpus are skipped, falling back to CPU"
May 01 15:59:16 blahaj ollama[113235]: time=2024-05-01T15:59:16.111+02:00 level=INFO source=routes.go:1141 msg="no GPU detected"
```
