From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-cuda: build with config.cudaSupport
Date: Thu, 04 Jul 2024 21:27:46 +0000
Message-ID: <324379.rc1666070790@nixpkgs.nixlore.dev>
In-Reply-To: <324379.patch.015d2ea8ad87@nixpkgs.nixlore.dev>
References: <324379@nixpkgs.nixlore.dev> <324379.patch.015d2ea8ad87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324379#discussion_r1666070790
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix

```
❯ time nix shell nixpkgs#hydra_unstable --command hydra-eval-jobs pkgs/top-level/release-cuda.nix -I . 2>/dev/null | jq length
1847

real    0m8.774s
user    0m0.156s
sys     0m0.420s
```
