From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postfixadmin: 3.3.13 -> 3.3.15
Date: Tue, 17 Dec 2024 22:41:08 +0000
Message-ID: <362517.rc1889325616@nixpkgs.nixlore.dev>
In-Reply-To: <362517.patch.622033733c68@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev> <362517.patch.622033733c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517#discussion_r1889325616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
> @@ -1,30 +1,48 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> -    rev = "${pname}-${version}";
> -    sha256 = "sha256-46bc34goAcRvaiyW7z0AvIcd8n61TL6vgLQ+y7nNKBQ=";
> +    owner = "postfixadmin";
> +    repo = "postfixadmin";
> +    rev = "refs/tags/postfixadmin-${finalAttrs.version}";

```suggestion
    tags = "postfixadmin-${finalAttrs.version}";
```
