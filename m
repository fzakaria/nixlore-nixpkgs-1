From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Thu, 21 Dec 2023 13:13:23 +0000
Message-ID: <275243.rc1434063127@nixpkgs.nixlore.dev>
In-Reply-To: <275243.patch.8ea126a4c4d1@nixpkgs.nixlore.dev>
References: <275243@nixpkgs.nixlore.dev> <275243.patch.8ea126a4c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275243#discussion_r1434063127
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cruft/default.nix b/pkgs/development/python-modules/cruft/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    sha256 = "sha256-qIVyNMoI3LsoOV/6XPa60Y1vTRvkezesF7wF9WVSLGk=";
> +  };
> +
> +  format = "pyproject";
> +
> +  nativeBuildInputs = with python3Packages; [ poetry-core ];
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  pythonPath = with python3Packages; [
```

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
