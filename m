From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {sourcery,vscode-extensions.sourcery.sourcery}: 1.16.0 -> 1.19.0
Date: Sun, 16 Jun 2024 14:55:49 +0000
Message-ID: <318527.c2171699252@nixpkgs.nixlore.dev>
In-Reply-To: <318527@nixpkgs.nixlore.dev>
References: <318527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318527#issuecomment-2171699252
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any place where this dependency change is documented?

The derivation uses autoPatchelfHook to auto-detect dependencies of prebuilt binaries. If you remove zlib from buildInputs, it's gonna complain about missing deps.
