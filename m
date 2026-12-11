From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] px: init at 0.11.0
Date: Fri, 11 Dec 2026 23:35:18 +0000
Message-ID: <512760.rc4895323590@nixpkgs.nixlore.dev>
In-Reply-To: <512760.patch.876c584d2012@nixpkgs.nixlore.dev>
References: <512760@nixpkgs.nixlore.dev> <512760.patch.876c584d2012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512760#discussion_r4895323590
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymcurl/default.nix b/pkgs/development/python-modules/pymcurl/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    # pymcurl expects to be in sync with libcurl version
> +    "test_libcurl_version_matches_pyproject"
> +
> +    # pymcurl expects curl to be built with NTLM support
> +    "test_check_deps"
> +  ];
> +
> +  pythonImportCheck = [

```suggestion
  pythonImportsCheck = [
```
