From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-branchless: fix build
Date: Tue, 03 Sep 2024 07:05:58 +0000
Message-ID: <339023.rc1741536633@nixpkgs.nixlore.dev>
In-Reply-To: <339023.patch.ce812432aded@nixpkgs.nixlore.dev>
References: <339023@nixpkgs.nixlore.dev> <339023.patch.ce812432aded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339023#discussion_r1741536633
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-branchless/default.nix b/pkgs/applications/version-management/git-branchless/default.nix
> @@ -50,13 +53,34 @@ rustPlatform.buildRustPackage rec {
>      "--skip=test_switch_pty"
>      "--skip=test_next_ambiguous_interactive"
>      "--skip=test_switch_auto_switch_interactive"
> +    "--skip=test_amend_undo"
> +    "--skip=test_switch_pty"
> +    "--skip=test_next_ambiguous_interactive"
> +    "--skip=test_switch_auto_switch_interactive"
> +    "--skip=test_amend_undo"

Duplicate
```suggestion
```
