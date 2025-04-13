From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: rev -> tag
Date: Sun, 13 Apr 2025 09:58:27 +0000
Message-ID: <397676.rc2041089392@nixpkgs.nixlore.dev>
In-Reply-To: <397676.patch.a566fe337bfb@nixpkgs.nixlore.dev>
References: <397676@nixpkgs.nixlore.dev> <397676.patch.a566fe337bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397676#discussion_r2041089392
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/j/j/package.nix b/pkgs/by-name/j/j/package.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "jsoftware";
>      repo = "jsource";
> -    rev = "${version}";
> +    tag = "${version}";

If this line is getting tweaked, might as well fix this too:

```suggestion
    tag = version;
```
