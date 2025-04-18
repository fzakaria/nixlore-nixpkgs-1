From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Fri, 18 Apr 2025 08:01:34 +0000
Message-ID: <388855.rc2050307617@nixpkgs.nixlore.dev>
In-Reply-To: <388855.patch.6a640f04c995@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev> <388855.patch.6a640f04c995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#discussion_r2050307617
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/eztrace/package.nix b/pkgs/by-name/ez/eztrace/package.nix
> @@ -2,43 +2,81 @@
> [...]
> -  meta = with lib; {
> +  doCheck = true;
> +
> +  meta = {
>      description = "Tool that aims at generating automatically execution trace from HPC programs";
> -    license = licenses.cecill-b;
> -    maintainers = [ ];
> +    license = lib.licenses.cecill-b;

```suggestion
    homepage = "https://eztrace.gitlab.io/eztrace/index.html";
    license = lib.licenses.cecill-b;
```
