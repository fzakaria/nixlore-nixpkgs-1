From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geo-activity-playground: init and init several deps for it
Date: Thu, 30 May 2024 20:05:08 +0000
Message-ID: <277386.rc1621369608@nixpkgs.nixlore.dev>
In-Reply-To: <277386.patch.5b66b8ac9026@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev> <277386.patch.5b66b8ac9026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386#discussion_r1621369608
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geo-activity-playground/package.nix b/pkgs/by-name/ge/geo-activity-playground/package.nix
> @@ -0,0 +1,51 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "geo-activity-playground";
> +  version = "0.20.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
