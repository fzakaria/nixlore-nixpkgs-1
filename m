From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove `--preserve=mode` from `cp` in `defaultUnpack`
Date: Thu, 05 Jun 2025 00:07:56 +0000
Message-ID: <413959.r2898460264@nixpkgs.nixlore.dev>
In-Reply-To: <413959@nixpkgs.nixlore.dev>
References: <413959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413959#pullrequestreview-2898460264
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think I buy it, not just on the provided grounds but also because of [`dontMakeSourcesWritable`](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-dontMakeSourcesWritable) -- which, unless it is set, which is rare -- paves over the modes created in unpack with `chmod -R u+w -- "$sourceRoot"`.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
