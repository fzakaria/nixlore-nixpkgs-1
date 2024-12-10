From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: add native Wayland option
Date: Tue, 10 Dec 2024 14:37:47 +0000
Message-ID: <363908.r2492536221@nixpkgs.nixlore.dev>
In-Reply-To: <363908@nixpkgs.nixlore.dev>
References: <363908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363908#pullrequestreview-2492536221
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! I can't test it on wayland, but both packages build with and without `nativeWayland = true`, changes look good

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 363908`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- osu-lazer
- osu-lazer-bin

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
