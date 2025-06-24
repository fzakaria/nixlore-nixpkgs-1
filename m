From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: add 1.31, 1.32, 1.33, drop 1.27, 1.28, 1.29, 1.30, set default 1.33
Date: Tue, 24 Jun 2025 15:18:54 +0000
Message-ID: <413580.c3000931670@nixpkgs.nixlore.dev>
In-Reply-To: <413580@nixpkgs.nixlore.dev>
References: <413580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413580#issuecomment-3000931670
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, copying from `top-level.nix`:

> In general we only want keep the last three minor versions around that
> correspond to the last three supported kubernetes versions:
> https://kubernetes.io/docs/setup/release/version-skew-policy/#supported-versions
> Exceptions are versions that we need to keep to allow upgrades from older NixOS releases

With that in mind, should we drop 1.29 now too?
