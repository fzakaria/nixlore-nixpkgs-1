From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.10.0 -> 6.11.1
Date: Sat, 27 Apr 2024 05:51:39 +0000
Message-ID: <307073.r2026348196@nixpkgs.nixlore.dev>
In-Reply-To: <307073@nixpkgs.nixlore.dev>
References: <307073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307073#pullrequestreview-2026348196
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that the following command runs successfully and the issue mentioned in the PR description is fixed.

```sh
NIXPKGS_ALLOW_UNFREE=1 nix run --impure 'github:checooh/nixpkgs/update-stm32cubemx#stm32cubemx'
```

Reviewed-by: xzfc <xzfc@users.noreply.github.com>
