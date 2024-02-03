From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 03 Feb 2024 13:09:10 +0000
Message-ID: <282133.rc1477063095@nixpkgs.nixlore.dev>
In-Reply-To: <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1477063095
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Multipole-accelerated capacitance extraction program";
> +    longDescription = ''
> +      Fastcap is a capacitance extraction program based on a
> +      multipole-accelerated algorithm.'';
> +    homepage = "https://www.rle.mit.edu/cpg/research_codes.htm";
> +    license = licenses.mit; # see "src/fastcap.c"

```suggestion
    license = licenses.mit;
```
