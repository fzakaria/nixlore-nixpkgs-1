From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: keep unsupported attributes, mark unsupported, explain why
Date: Fri, 12 Jan 2024 00:27:07 +0000
Message-ID: <266475.c1888196754@nixpkgs.nixlore.dev>
In-Reply-To: <266475@nixpkgs.nixlore.dev>
References: <266475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266475#issuecomment-1888196754
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `cuda-library-samples`

Going through https://github.com/NixOS/nixpkgs/pull/280386 I see that `cuda-library-samples` still contain `optionalAttrs` (e.g. they're confusingly missing in `nix-instantiate` in the linked PR) even after https://github.com/NixOS/nixpkgs/issues/273794
