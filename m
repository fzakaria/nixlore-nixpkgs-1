From: "CnTeng" <CnTeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentofu-ls: 0-unstable-2025-02-26 -> 0.0.2
Date: Tue, 10 Jun 2025 14:59:52 +0000
Message-ID: <415582.c2959597646@nixpkgs.nixlore.dev>
In-Reply-To: <415582@nixpkgs.nixlore.dev>
References: <415582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415582#issuecomment-2959597646
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try supplying the `version` to `ldflags`? Like so, we could add `versionCheckHook`. For now, `tofu-ls --version` gives `0.0.1-alpha8`.
> 
> Also, maybe we should consider moving this package to `tofu-ls/package.nix`.

~~The version cannot be [specified using ldflags](https://github.com/opentofu/tofu-ls/blob/a3b5545b00248f766e9ce60d1ed50cd4769cb919/version.go#L23).~~
~~And, it is written in the [VERSION](https://github.com/opentofu/tofu-ls/blob/main/version/VERSION) file.~~

Should I add info to top-level/aliases.nix after moving the package?
