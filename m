From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 0.4.0-unstable-2024-11-11 -> 0.4.0-unstable-2024-11-22
Date: Tue, 26 Nov 2024 07:07:17 +0000
Message-ID: <358955.r2460574353@nixpkgs.nixlore.dev>
In-Reply-To: <358955@nixpkgs.nixlore.dev>
References: <358955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358955#pullrequestreview-2460574353
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
./result/bin/chirp
/nix/store/gdl97m36ilxbjhq9d9xs3h4zq2lnpbv2-chirp-0.4.0-unstable-2024-11-22/lib/python3.12/site-packages/chirp/drivers/uv5r.py:897: DeprecationWarning: Invalid negative seek from 0x1912 to 0x1910
  self._memobj = bitwise.parse(MEM_FORMAT % self._mem_params, self._mmap)
```
- [x] binaries work in so far that my Baofeng config can be opened

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
