From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.google-cloud-bigquery: 3.19.0 -> 3.20.1
Date: Tue, 02 Apr 2024 12:54:04 +0000
Message-ID: <300914.rc1547824863@nixpkgs.nixlore.dev>
In-Reply-To: <300914.patch.799834a7bba8@nixpkgs.nixlore.dev>
References: <300914@nixpkgs.nixlore.dev> <300914.patch.799834a7bba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300914#discussion_r1547824863
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-bigquery/default.nix b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
> @@ -23,22 +23,27 @@
> [...]
>    };
>  
> -  propagatedBuildInputs = [
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  dpendencies = [

```suggestion
  dependencies = [
```
