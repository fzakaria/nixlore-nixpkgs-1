From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinxygen: init at 1.0.4
Date: Sun, 27 Oct 2024 05:57:58 +0000
Message-ID: <351219.rc1817988644@nixpkgs.nixlore.dev>
In-Reply-To: <351219.patch.4217d1a76f21@nixpkgs.nixlore.dev>
References: <351219@nixpkgs.nixlore.dev> <351219.patch.4217d1a76f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351219#discussion_r1817988644
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sphinxygen/package.nix b/pkgs/by-name/sp/sphinxygen/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pythonImportsCheck = [ "sphinxygen" ];
> +
> +  meta = with lib; {
> +    description = "Generates Sphinx markup from an XML description extracted by Doxygen";
> +    homepage = "https://gitlab.com/drobilla/sphinxygen";
> +    changelog = "https://gitlab.com/drobilla/sphinxygen/-/releases/v${version}";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ samueltardieu ];

```suggestion
  meta = {
    description = "Generates Sphinx markup from an XML description extracted by Doxygen";
    homepage = "https://gitlab.com/drobilla/sphinxygen";
    changelog = "https://gitlab.com/drobilla/sphinxygen/-/releases/v${version}";
    license = lib.licenses.isc;
    maintainers = with lib.maintainers; [ samueltardieu ];
```
