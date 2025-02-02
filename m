From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix locale archive path
Date: Sun, 02 Feb 2025 19:40:54 +0000
Message-ID: <375062.rc1938562680@nixpkgs.nixlore.dev>
In-Reply-To: <375062.patch.6bb23b89018f@nixpkgs.nixlore.dev>
References: <375062@nixpkgs.nixlore.dev> <375062.patch.6bb23b89018f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375062#discussion_r1938562680
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -460,6 +460,7 @@ in {
>    hound = handleTest ./hound.nix {};
>    hub = handleTest ./git/hub.nix {};
>    hydra = handleTest ./hydra {};
> +  i18n = handleTest ./i18n.nix {};

I would also favour `runTest` instead here.
