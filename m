From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotrash: init at 0.4.7
Date: Sat, 01 Jun 2024 08:38:49 +0000
Message-ID: <316350.rc1623179909@nixpkgs.nixlore.dev>
In-Reply-To: <316350.patch.d6ece75b2f09@nixpkgs.nixlore.dev>
References: <316350@nixpkgs.nixlore.dev> <316350.patch.d6ece75b2f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316350#discussion_r1623179909
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autotrash/default.nix b/pkgs/development/python-modules/autotrash/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  build-system = [ poetry-core ];
> +
> +  pythonImportsCheck = [ "autotrash" ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description = "Tool to automatically purge old trashed files";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
