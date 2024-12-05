From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.1 -> 1.11.2, julia_19{,-bin}: drop
Date: Thu, 05 Dec 2024 23:48:59 +0000
Message-ID: <361178.r2483250525@nixpkgs.nixlore.dev>
In-Reply-To: <361178@nixpkgs.nixlore.dev>
References: <361178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361178#pullrequestreview-2483250525
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks!

I do still see these errors that we had with `julia_111-bin` before, any idea what it's about?

```shell
[nix-shell:~/.cache/nixpkgs-review/pr-361178/nixpkgs]$ nix run .#julia_111-bin
warning: Git tree '/home/tom/.cache/nixpkgs-review/pr-361178/nixpkgs' is dirty
[ Info: Precompiling InteractiveUtils [b77e0a4c-d291-57a0-90e8-8db25a27a240] (cache misses: ocachefile invalid checksum (1), mismatched flags (1))
[ Info: Precompiling REPL [3fa0cd96-eef1-5676-8a61-b3b8758bbffb] (cache misses: wrong dep version loaded (1), mismatched flags (1))
```

Reviewed-by: thomasjm <thomasjm@users.noreply.github.com>
