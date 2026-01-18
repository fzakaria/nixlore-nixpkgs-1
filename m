From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glycin-loaders: replace `glycinPathsPatch` with setup hook
Date: Sun, 18 Jan 2026 18:01:38 +0000
Message-ID: <364572.c3765553305@nixpkgs.nixlore.dev>
In-Reply-To: <364572@nixpkgs.nixlore.dev>
References: <364572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364572#issuecomment-3765553305
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the patches and sorry, I somehow missed this.

In the meanwhile we have introduced `libglycin` package for non-Rust programs and I think it makes more sense to have the setup hook there. But the vendor patching is not relevant for non-Rust programs so I have split it into a separate hook defined in passthru.

I took the liberty to rebase this change set and split it into more commits as part of introduction of libglycin-gtk4 in https://github.com/NixOS/nixpkgs/pull/481377
