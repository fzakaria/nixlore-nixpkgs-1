From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages: update font related packages (fonttools, ufoprocessor, afdko, fontpens)
Date: Mon, 09 Dec 2024 17:31:21 +0000
Message-ID: <363578.rc1876396873@nixpkgs.nixlore.dev>
In-Reply-To: <363578.patch.cc07d62bc20a@nixpkgs.nixlore.dev>
References: <363578@nixpkgs.nixlore.dev> <363578.patch.cc07d62bc20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363578#discussion_r1876396873
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontpens/default.nix b/pkgs/development/python-modules/fontpens/default.nix
> @@ -1,21 +1,25 @@
> [...]
> -    pname = "fontPens";
> -    inherit version;
> -    sha256 = "1za15dzsnymq6d9x7xdfqwgw4a3003wj75fn2crhyidkfd2s3nd6";
> -    extension = "zip";
> +  src = fetchFromGitHub {
> +    owner = "robotools";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
