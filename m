From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json2ts: fix build on darwin; allow case insensitive import
Date: Sat, 23 Nov 2024 11:45:54 +0000
Message-ID: <358398.r2456393931@nixpkgs.nixlore.dev>
In-Reply-To: <358398@nixpkgs.nixlore.dev>
References: <358398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358398#pullrequestreview-2456393931
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good.

Manually tested on darwin

```
nix-build --argstr system aarch64-darwin -A json2ts
/nix/store/g6s4342v2n0x4bg88c6r1j343xdh5vkk-json2ts
```

Reviewed-by: imincik <imincik@users.noreply.github.com>
