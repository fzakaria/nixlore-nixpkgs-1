From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.19.0 -> 1.21.0
Date: Fri, 08 Nov 2024 23:11:24 +0000
Message-ID: <354204.c2465884725@nixpkgs.nixlore.dev>
In-Reply-To: <354204@nixpkgs.nixlore.dev>
References: <354204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354204#issuecomment-2465884725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I moved the docstubs block so that we can achieve the same effect inside the `rec`. After this change, the docstubs are not in a separate derivation so the result can't be reused in case of incremental building. Not a drama, though.

Ok it is a bit more streamlined now at least.
Thanks for taking the time to conduct the change.

> As for the `rec`, I can't seem to find examples of the `finalAttrs` pattern with `buildNpmPackage` so it might be not compatible. For now it looks like `rec` might be the only way.

Indeed, my bad. The `finalAttrs` is only possible with the original `mkDerivation` builder.
