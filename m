From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to override arguments of rustPlatform.fetchCargoVendor
Date: Mon, 09 Jun 2025 21:36:07 +0000
Message-ID: <415397.c2957093558@nixpkgs.nixlore.dev>
In-Reply-To: <415397@nixpkgs.nixlore.dev>
References: <415397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415397#issuecomment-2957093558
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from making `cargoHash` and other vendor-related arguments overridable, we could also override `cargoDeps`.
