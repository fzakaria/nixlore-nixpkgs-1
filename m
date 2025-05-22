From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 22 May 2025 22:00:55 +0000
Message-ID: <402019.rc2103457075@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.a59f0a67a356@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.a59f0a67a356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2103457075
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11-mkdoc/default.nix b/pkgs/development/python-modules/pybind11-mkdoc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Docstring extraction tool for pybind11 C++ bindings";
> +    homepage = "https://github.com/pybind/pybind11_mkdoc";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ phodina ];
> +    mainProgram = "pybind11_mkdoc";
> +  };

Consider:
```suggestion
  meta = {
    description = "Docstring extraction tool for pybind11 C++ bindings";
    homepage = "https://github.com/pybind/pybind11_mkdoc";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ phodina ];
    mainProgram = "pybind11_mkdoc";
  };
```
