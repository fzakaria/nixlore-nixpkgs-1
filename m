From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tiny-cuda-nn: mark as broken when !cudaSupport
Date: Fri, 04 Apr 2025 14:50:19 +0000
Message-ID: <395593.c2778958372@nixpkgs.nixlore.dev>
In-Reply-To: <395593@nixpkgs.nixlore.dev>
References: <395593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395593#issuecomment-2778958372
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to pass at least

```nix
{
  allowUnfree = true;
  cudaSupport = true;
}
```

EDIT: sorry, on my phone, longer explanation about why CUDA isn’t built by default and the tooling is conditioned on those being set later today
