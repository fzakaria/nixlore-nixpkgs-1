From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.simsimd: 6.2.1 -> 6.2.2
Date: Sat, 21 Dec 2024 22:07:44 +0000
Message-ID: <366921.c2558252865@nixpkgs.nixlore.dev>
In-Reply-To: <366921@nixpkgs.nixlore.dev>
References: <366921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366921#issuecomment-2558252865
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @NickCao this fails bad on aarch64-linux

https://gist.github.com/PerchunPak/b4a329712d9e29b016a5e375aedb966d

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366921`

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- immich-machine-learning
- immich-machine-learning.dist
- python311Packages.albucore
- python311Packages.albucore.dist
- python311Packages.albumentations
- python311Packages.albumentations.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.simsimd
- python311Packages.simsimd.dist
- python312Packages.albucore
- python312Packages.albucore.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.simsimd
- python312Packages.simsimd.dist

---

### `x86_64-darwin`

  :white_check_mark: 16 packages built:

- python311Packages.albucore
- python311Packages.albucore.dist
- python311Packages.albumentations
- python311Packages.albumentations.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.simsimd
- python311Packages.simsimd.dist
- python312Packages.albucore
- python312Packages.albucore.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.simsimd
- python312Packages.simsimd.dist

---
### `aarch64-darwin`

  :white_check_mark: 16 packages built:

- python311Packages.albucore
- python311Packages.albucore.dist
- python311Packages.albumentations
- python311Packages.albumentations.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.simsimd
- python311Packages.simsimd.dist
- python312Packages.albucore
- python312Packages.albucore.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.simsimd
- python312Packages.simsimd.dist
