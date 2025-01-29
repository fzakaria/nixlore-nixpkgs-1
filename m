From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftowrite: init at 2021.05.03
Date: Wed, 29 Jan 2025 15:52:50 +0000
Message-ID: <377379.rc1934145493@nixpkgs.nixlore.dev>
In-Reply-To: <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
References: <377379@nixpkgs.nixlore.dev> <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377379#discussion_r1934145493
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftowrite/package.nix b/pkgs/by-name/pd/pdftowrite/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/apebl/pdftowrite";
> +    description = "Utility that converts PDF to Stylus Labs Write documents, and vice versa";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ henrispriet ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/apebl/pdftowrite";
    description = "Utility that converts PDF to Stylus Labs Write documents, and vice versa";
    platforms = lib.platforms.linux;
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ henrispriet ];
  };
```
