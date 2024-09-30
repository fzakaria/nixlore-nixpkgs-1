From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at 1.24.1
Date: Mon, 30 Sep 2024 14:53:04 +0000
Message-ID: <343967.rc1781294693@nixpkgs.nixlore.dev>
In-Reply-To: <343967.patch.e6c6c55f40ff@nixpkgs.nixlore.dev>
References: <343967@nixpkgs.nixlore.dev> <343967.patch.e6c6c55f40ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343967#discussion_r1781294693
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tconbeer";
> +    repo = "harlequin";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-3Rb47zkWsC6RJhk1btQc/kwxpFFWVnxY2PJooHB7IzQ=";
> +  };
> +
> +  build-system = with python3.pkgs; [

```suggestion
  build-system = with python3Packages; [
```
