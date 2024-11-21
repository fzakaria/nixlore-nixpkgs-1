From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aactivator: init at 2.0.0
Date: Thu, 21 Nov 2024 13:48:56 +0000
Message-ID: <357493.rc1852133341@nixpkgs.nixlore.dev>
In-Reply-To: <357493.patch.6229cb20ccf3@nixpkgs.nixlore.dev>
References: <357493@nixpkgs.nixlore.dev> <357493.patch.6229cb20ccf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357493#discussion_r1852133341
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aa/aactivator/package.nix b/pkgs/by-name/aa/aactivator/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "aactivator";
> +  version = "2.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Yelp";
> +    repo = pname;

```suggestion
    repo = "aactivator";
```
