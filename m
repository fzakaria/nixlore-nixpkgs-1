From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zitadel: 2.40.3 -> 2.42.10, build fixes and cleanup
Date: Tue, 16 Jan 2024 12:07:12 +0000
Message-ID: <277643.c1893613968@nixpkgs.nixlore.dev>
In-Reply-To: <277643@nixpkgs.nixlore.dev>
References: <277643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277643#issuecomment-1893613968
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/p42b90w9sz07d702fg3xy6fn80p3nyi3-zitadel-console-buf-generated.drv':
>          specified: sha256-h/5K6PvEFyjzS5p7SfuDIk91TkN1iPc+iXor8T/QSeE=
>             got:    sha256-3I+O0D3xYjDaBUsobTwhXjwsLpJbjpRKVaHVlql+igg=
> ```

I was getting that error for the current version, is this for that or the updated versions here?
