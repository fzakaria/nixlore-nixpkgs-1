From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: useFetchCargoVendor
Date: Tue, 28 Jan 2025 13:32:53 +0000
Message-ID: <377551.c2619010666@nixpkgs.nixlore.dev>
In-Reply-To: <377551@nixpkgs.nixlore.dev>
References: <377551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377551#issuecomment-2619010666
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
nix build -f. kanata.cargoDeps --rebuild -L
```
verified on aarch64-darwin
