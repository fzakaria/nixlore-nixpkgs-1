From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] `buildFHSEnv`-based derivations in nixpkgs often omit `version`
Date: Sun, 03 Nov 2024 22:19:52 +0000
Message-ID: <336576.c2453597809@nixpkgs.nixlore.dev>
In-Reply-To: <336576@nixpkgs.nixlore.dev>
References: <336576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336576#issuecomment-2453597809
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 what version do you expect to b given? seems similar to "environments", "patches": https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-1431348167

is it all `1.0.0` (seems odd for me)? Or the same version as the package (then how would you deal with multiple packages being combined in a single one)?

we first should find a reasonable agreement, before we take actions
