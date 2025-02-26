From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix locale archive path
Date: Wed, 26 Feb 2025 21:59:48 +0000
Message-ID: <375062.rc1972480819@nixpkgs.nixlore.dev>
In-Reply-To: <375062.rc1938562680@nixpkgs.nixlore.dev>
References: <375062@nixpkgs.nixlore.dev> <375062.rc1938562680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375062#discussion_r1972480819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -460,6 +460,7 @@ in {
>    hound = handleTest ./hound.nix {};
>    hub = handleTest ./git/hub.nix {};
>    hydra = handleTest ./hydra {};
> +  i18n = handleTest ./i18n.nix {};

runTests is newer and handleTest is deprecated see #383870
