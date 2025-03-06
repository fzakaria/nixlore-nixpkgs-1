From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {lnx,lsp-ai,lapce,lazymc,lightdm-mobile-greeter}: use fetchCargoVendor
Date: Thu, 06 Mar 2025 16:27:28 +0000
Message-ID: <387583.r2665010112@nixpkgs.nixlore.dev>
In-Reply-To: <387583@nixpkgs.nixlore.dev>
References: <387583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387583#pullrequestreview-2665010112
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix-build -A lapce -A lazymc -A lightdm-mobile-greeter -A lnx -A lsp-ai
/nix/store/2gch9wh52rlar1rf2sannn369hp6k4ch-lapce-0.4.2
/nix/store/bk43c7f2lr57fays08h5p8nl9rpvcw8k-lazymc-0.2.11
/nix/store/mkv9y31r7yx36qzvcjsrm3m2ip9c7bgf-lightdm-mobile-greeter-2022-10-30
/nix/store/v96rbr6xbgx9zxvaqgnln93m5bhb1d5s-lnx-unstable-2022-06-25
/nix/store/bj8d5hqwx63mlzcshdh3m18i50wvmyyq-lsp-ai-0.7.1
```

thank you!

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
