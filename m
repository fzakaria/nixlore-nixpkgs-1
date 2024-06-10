From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at 20230525.1
Date: Mon, 10 Jun 2024 09:52:57 +0000
Message-ID: <308431.rc1632974010@nixpkgs.nixlore.dev>
In-Reply-To: <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
References: <308431@nixpkgs.nixlore.dev> <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308431#discussion_r1632974010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +, geckodriver
> +, makeWrapper
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "eye-witness";
> +  version = "20230525.1";
> +  pyproject = false;

```suggestion
  format = "other";
```
