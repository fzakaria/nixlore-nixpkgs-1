From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 01:26:17 +0000
Message-ID: <328849.rc1724163353@nixpkgs.nixlore.dev>
In-Reply-To: <328849.rc1724148169@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.rc1724148169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724163353
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrc/package.nix b/pkgs/by-name/mr/mrc/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ libmcfp ];
> +
> +  meta = {
> +    homepage = "https://github.com/mhekkel/mrc";
> +    description = "Maartens Resource Compiler";

```suggestion
    description = "A compiler that enables embedding resources directly into executable files";
```
