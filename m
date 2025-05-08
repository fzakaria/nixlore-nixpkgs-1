From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Thu, 08 May 2025 07:46:28 +0000
Message-ID: <405028.r2824150821@nixpkgs.nixlore.dev>
In-Reply-To: <405028@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#pullrequestreview-2824150821
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :+1:
```bash
nix run github:Bohreromir/nixpkgs/artisan-build#artisan
```
![image](https://github.com/user-attachments/assets/36e084b9-2f6e-420e-840f-c02748be79d7)

---

https://github.com/NixOS/nixpkgs/pull/405028/files#r2078832197

I'm fine either way for this closed topic -- updating this or leaving it as is.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405028`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- artisan
- python312Packages.phidget22
- python312Packages.phidget22.dist
- python312Packages.yoctopuce
- python312Packages.yoctopuce.dist
- python313Packages.phidget22
- python313Packages.phidget22.dist
- python313Packages.yoctopuce
- python313Packages.yoctopuce.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.phidget22
- python312Packages.phidget22.dist
- python312Packages.yoctopuce
- python312Packages.yoctopuce.dist
- python313Packages.phidget22
- python313Packages.phidget22.dist
- python313Packages.yoctopuce
- python313Packages.yoctopuce.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.yoctopuce
- python312Packages.yoctopuce.dist
- python313Packages.yoctopuce
- python313Packages.yoctopuce.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.yoctopuce
- python312Packages.yoctopuce.dist
- python313Packages.yoctopuce
- python313Packages.yoctopuce.dist

Reviewed-by: kachick <kachick@users.noreply.github.com>
