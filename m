From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sccache: 0.19.0 -> 0.21.0, enable tests, modernize
Date: Fri, 11 Dec 2026 23:37:11 +0000
Message-ID: <601084.c7638897173@nixpkgs.nixlore.dev>
In-Reply-To: <601084@nixpkgs.nixlore.dev>
References: <601084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084#issuecomment-7638897173
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · e3ab1d0dda1cfc0e38681f8a5bdb55bd812626f4 → 1371bc77b6bcbfcff46b1021bf0b99eee96affe2
```sh
npb -s x86_64-linux -s aarch64-darwin --base e3ab1d0dda1cfc0e38681f8a5bdb55bd812626f4 --head d54f2b0da825ce8e5ee8bf15fbb3f8355c1aad45 --patch d54f2b0da825ce8e5ee8bf15fbb3f8355c1aad45...1371bc77b6bcbfcff46b1021bf0b99eee96affe2
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `sccache`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `sccache`
