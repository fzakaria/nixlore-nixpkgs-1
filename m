From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 21 Apr 2025 04:29:04 +0000
Message-ID: <393359.c2817605168@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2817605168
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally, Nixpkgs only keeps multiple versions of the same package occasionally, particularly when the different versions are all in widespread use (postgres, gtk, python, etc). If a particular user really needs an older version of an arbitrary package, the solution is usually to import an older version of Nixpkgs (with an additional flake input or channel) just for the specific packages that are needed.

That sounds reasonable. I'll fix `ollama`'s version overriding instead (with the new `buildGoModule (finalAttrs: { })`).
