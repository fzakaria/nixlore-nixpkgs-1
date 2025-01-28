From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: useFetchCargoVendor
Date: Tue, 28 Jan 2025 13:32:08 +0000
Message-ID: <377550.c2619008444@nixpkgs.nixlore.dev>
In-Reply-To: <377550@nixpkgs.nixlore.dev>
References: <377550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377550#issuecomment-2619008444
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
nix build -f. atuin.cargoDeps --rebuild -L
```
verified on ~~aarch64-linux~~  aarch64-darwin (typo, I'm sorry)
