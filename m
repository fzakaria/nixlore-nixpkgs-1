From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: Add `meta.pkgConfigModules` and test
Date: Mon, 29 Jan 2024 10:29:58 +0000
Message-ID: <261484.c1914401789@nixpkgs.nixlore.dev>
In-Reply-To: <261484@nixpkgs.nixlore.dev>
References: <261484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261484#issuecomment-1914401789
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/280122#issuecomment-1914398331 we noticed that packages with zero modules fail the test due to empty output.

Proposed the fix as https://github.com/NixOS/nixpkgs/pull/284740
