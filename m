From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove `--preserve=mode` from `cp` in `defaultUnpack`
Date: Thu, 05 Jun 2025 05:02:39 +0000
Message-ID: <413959.c2942756144@nixpkgs.nixlore.dev>
In-Reply-To: <413959@nixpkgs.nixlore.dev>
References: <413959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413959#issuecomment-2942756144
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `tests.stdenv.structuredAttrsByDefault.test-golden-example-structuredAttrs`

This is due to a `jq` build issue; I put up https://github.com/NixOS/nixpkgs/pull/414140 to fix it.
