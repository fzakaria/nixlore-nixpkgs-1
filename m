From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: useFetchCargoVendor
Date: Tue, 28 Jan 2025 13:37:16 +0000
Message-ID: <377550.c2619030340@nixpkgs.nixlore.dev>
In-Reply-To: <377550@nixpkgs.nixlore.dev>
References: <377550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377550#issuecomment-2619030340
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
nix build -f. atuin.cargoDeps.vendorStaging -L --rebuild
nix build -f. atuin
```
verified these on aarch64-darwin
