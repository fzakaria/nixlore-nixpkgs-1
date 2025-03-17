From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edirect: init at 23.6.20250307
Date: Mon, 17 Mar 2025 18:23:07 +0000
Message-ID: <390723.rc1999380086@nixpkgs.nixlore.dev>
In-Reply-To: <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
References: <390723@nixpkgs.nixlore.dev> <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390723#discussion_r1999380086
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edirect/package.nix b/pkgs/by-name/ed/edirect/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +  '';
> +  meta = with lib; {
> +    description = "NCBI Entrez Direct (EDirect) Utility for accessing the NCBI's set of databases";
> +    homepage = "https://www.ncbi.nlm.nih.gov/books/NBK179288/";
> +    license = licenses.publicDomain;
> +    maintainers = with maintainers; [ mulatta ];
> +    platforms = platforms.all;
> +  };

- #208242 

```suggestion
  meta = {
    description = "NCBI Entrez Direct (EDirect) Utility for accessing the NCBI's set of databases";
    homepage = "https://www.ncbi.nlm.nih.gov/books/NBK179288/";
    license = lib.licenses.publicDomain;
    maintainers = with lib.maintainers; [ mulatta ];
    platforms = lib.platforms.all;
  };
```
