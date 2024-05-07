From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.customtkinter: init at 5.2.2
Date: Tue, 07 May 2024 13:01:11 +0000
Message-ID: <306344.rc1592443579@nixpkgs.nixlore.dev>
In-Reply-To: <306344.patch.b2cf9595f94b@nixpkgs.nixlore.dev>
References: <306344@nixpkgs.nixlore.dev> <306344.patch.b2cf9595f94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306344#discussion_r1592443579
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, tkinter
> +, darkdetect
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "customtkinter";
> +  version = "5.2.2";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
