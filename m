From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Wed, 06 Mar 2024 18:13:27 +0000
Message-ID: <269586.c1981507710@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#issuecomment-1981507710
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check out https://github.com/NixOS/nix/issues/9050#issuecomment-1981505272, where I proposed this:

- `lib.attrsets.removeKeys :: List -> Attrs -> Attrs`
- `lib.attrsets.selectKeys :: List -> Attrs -> Attrs`

Would be very consistent and not conflict with any `builtins` names.
