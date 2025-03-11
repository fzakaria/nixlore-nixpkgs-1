From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix propagatedUserEnvPkgs when __structuredAttrs is true
Date: Tue, 11 Mar 2025 08:16:35 +0000
Message-ID: <388908.c2713103953@nixpkgs.nixlore.dev>
In-Reply-To: <388908@nixpkgs.nixlore.dev>
References: <388908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388908#issuecomment-2713103953
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I think it works regardless of `__structuredAttrs`.  When `__structuredAttrs` is false, `propagatedUserEnvPkgs` is a space separated string.  The output file `$out/nix-support/propagated-user-env-packages` is identical in both cases.
