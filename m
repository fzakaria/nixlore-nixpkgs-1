From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaxlib: fix bazel hash
Date: Tue, 25 Jun 2024 20:34:38 +0000
Message-ID: <321559.c2189920048@nixpkgs.nixlore.dev>
In-Reply-To: <321559@nixpkgs.nixlore.dev>
References: <321559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321559#issuecomment-2189920048
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage can you build `/nix/store/l1maq7336n7zzpsv8y17kbnczxmdkwhx-bazel-build-jaxlib-0.4.28-deps.tar.gz.drv`

EDIT: if the `.drv` doesn't exist you can try `nix build nixpkgs#python3Packages.jaxlib.src`
EDIT2: omg it's o stupid we only expose `bazel-build` as a string in `src` and not, at the very least, as a derivation/an attrset in passthru
