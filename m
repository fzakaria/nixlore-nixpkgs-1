From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix locale archive path
Date: Sun, 02 Feb 2025 20:34:28 +0000
Message-ID: <375062.rc1938574365@nixpkgs.nixlore.dev>
In-Reply-To: <375062.rc1938562680@nixpkgs.nixlore.dev>
References: <375062@nixpkgs.nixlore.dev> <375062.rc1938562680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375062#discussion_r1938574365
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -460,6 +460,7 @@ in {
>    hound = handleTest ./hound.nix {};
>    hub = handleTest ./git/hub.nix {};
>    hydra = handleTest ./hydra {};
> +  i18n = handleTest ./i18n.nix {};

Comments like these are hard to deal with without further information. Why should `runTest` be used rather than `handleTest` in this case?
