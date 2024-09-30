From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at 1.24.1
Date: Mon, 30 Sep 2024 13:23:52 +0000
Message-ID: <343967.rc1781124748@nixpkgs.nixlore.dev>
In-Reply-To: <343967.rc1780984416@nixpkgs.nixlore.dev>
References: <343967@nixpkgs.nixlore.dev> <343967.rc1780984416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343967#discussion_r1781124748
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pythonImportsCheck = [
> +    "harlequin"
> +    "harlequin_duckdb"
> +    "harlequin_sqlite"
> +    "harlequin_vscode"
> +  ];
> +
> +  meta = {

This test is simply running `harlequin --version`.
Is this command supposed to exist ? Currently, it is failing with the message you are seeing.
