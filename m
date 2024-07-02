From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstwriter: init at 0.1
Date: Tue, 02 Jul 2024 09:37:10 +0000
Message-ID: <323987.rc1662204156@nixpkgs.nixlore.dev>
In-Reply-To: <323987.patch.ff4904b7a7af@nixpkgs.nixlore.dev>
References: <323987@nixpkgs.nixlore.dev> <323987.patch.ff4904b7a7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323987#discussion_r1662204156
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typstwriter/package.nix b/pkgs/by-name/ty/typstwriter/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [ "typstwriter" ];
> +
> +  meta = {
> +    description = "An integrated editor for the typst typesetting system";
> +    homepage = "https://github.com/Bzero/typstwriter";
> +    license = lib.licenses.mit;

```suggestion
    homepage = "https://github.com/Bzero/typstwriter";
    changelog = "https://github.com/Bzero/typstwriter/releases/tag/V${version}";
    license = lib.licenses.mit;
```
