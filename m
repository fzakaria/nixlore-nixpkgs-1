From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: 14.1.1 -> 14.9.0
Date: Thu, 21 Mar 2024 18:54:01 +0000
Message-ID: <285140.rc1534481878@nixpkgs.nixlore.dev>
In-Reply-To: <285140.patch.4cfb3b5a5344@nixpkgs.nixlore.dev>
References: <285140@nixpkgs.nixlore.dev> <285140.patch.4cfb3b5a5344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285140#discussion_r1534481878
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1351,8 +1351,8 @@ let
>            # semver scheme, contrary to preview versions which are listed on
>            # the VSCode Marketplace and use a calver scheme. We should avoid
>            # using preview versions, because they expire after two weeks.
> -          version = "14.1.1";
> -          sha256 = "sha256-eSN48IudpHYzT4u+S4b2I2pyEPyOwBCSL49awT/mzEE=";
> +          version = "14.8.2";

```suggestion
          version = "14.9.0";
```

Please update meta.description:

> description = "A Visual Studio Code extension for extending git capabilities";

Feel free to improve the description. But try to keep the format of no '.' in the end. And starting with 'A Visual Studio Code extension ...'
