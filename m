From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsf-ordlista: init at unstable-2022-08-15
Date: Thu, 09 Nov 2023 00:08:19 +0000
Message-ID: <266344.rc1387330560@nixpkgs.nixlore.dev>
In-Reply-To: <266344.patch.3c97878788ef@nixpkgs.nixlore.dev>
References: <266344@nixpkgs.nixlore.dev> <266344.patch.3c97878788ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266344#discussion_r1387330560
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ns/nsf-ordlista/package.nix b/pkgs/by-name/ns/nsf-ordlista/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +, stdenvNoCC
> +, fetchzip
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "nsf-ordlista";
> +  version = "unstable-2022-08-15";
> +  src = fetchzip {
> +    url = "http://www2.scrabbleforbundet.no/wp-content/uploads/2022/08/nsf2022.zip";

Found this
```suggestion
    url = "http://www2.scrabbleforbundet.no/wp-content/uploads/2023/08/nsf2023.zip";
```
