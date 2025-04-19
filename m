From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: 1.5.31 -> 1.5.32
Date: Sat, 19 Apr 2025 10:59:52 +0000
Message-ID: <399949.rc2051453396@nixpkgs.nixlore.dev>
In-Reply-To: <399949.patch.4344578f9d2d@nixpkgs.nixlore.dev>
References: <399949@nixpkgs.nixlore.dev> <399949.patch.4344578f9d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399949#discussion_r2051453396
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -61,13 +61,13 @@ in
> [...]
>    pname = "ibus";
> -  version = "1.5.31";
> +  version = "1.5.32";
>  
>    src = fetchFromGitHub {
>      owner = "ibus";
>      repo = "ibus";
>      rev = version;

Would be nice to also modernize this:

```suggestion
    tag = version;
```
