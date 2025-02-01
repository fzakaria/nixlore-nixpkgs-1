From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2025.1.4
Date: Sat, 01 Feb 2025 20:54:52 +0000
Message-ID: <378350.rc1938344028@nixpkgs.nixlore.dev>
In-Reply-To: <378350.patch.b857181f83c7@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev> <378350.patch.b857181f83c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350#discussion_r1938344028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libxmlxx5/package.nix b/pkgs/by-name/li/libxmlxx5/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildInputs = [ glibmm ];
> +
> +  propagatedBuildInputs = [ libxml2 ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "C++ wrapper for the libxml2 XML parser library, version 5";

```suggestion
    description = "C++ wrapper for the libxml2 XML parser library";
```
