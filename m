From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: john: Missing AVX2 support
Date: Thu, 18 Jul 2024 17:16:06 +0000
Message-ID: <328226.c2237111234@nixpkgs.nixlore.dev>
In-Reply-To: <328226@nixpkgs.nixlore.dev>
References: <328226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328226#issuecomment-2237111234
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

> our automatic CPU fallback feature

Who is "our" and where is that feature, please? Can we (nixpkgs) use it too?

> It was [brought to my attention](https://github.com/openwall/john/issues/5513#issuecomment-2236594571) we do not compile `john` with AVX2 support, which might have significant negative performance effects.

How does nixpkgs usually deal with this? Can we expose it via something like `pkgs.pkgs-x86-64-v4-Linux` or `(import <nixpkgs> { system = "x86_64-v4-linux" }).john`?
