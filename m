From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Fri, 02 May 2025 13:13:41 +0000
Message-ID: <402112.c2847175481@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2847175481
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did get it to build for ROCm. WebUI lanched without issues. Running any model failed with:
```
!!! Exception during processing !!! HIP error: invalid device function
```
