From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 20:21:01 +0000
Message-ID: <388749.c2711732593@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711732593
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> probably the best way to deal with it is to use the [7b57f38](https://github.com/NixOS/nixpkgs/commit/7b57f3840d5dd7c155d7f5f641bb35c690061b06) as the base and add `--unset NIX_HARDENING_ENABLE`

I think this may require further consideration, as there's no similar practice in nixpkgs and it MIGHT introduce security risks. I believe there should be some method to override the wrapped clang. Let me find it out.
