From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pym3u8downloader: init at 0.1.5
Date: Sat, 07 Dec 2024 13:25:07 +0000
Message-ID: <335463.rc1874416152@nixpkgs.nixlore.dev>
In-Reply-To: <335463.rc1869067395@nixpkgs.nixlore.dev>
References: <335463@nixpkgs.nixlore.dev> <335463.rc1869067395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335463#discussion_r1874416152
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyloggermanager/default.nix b/pkgs/development/python-modules/pyloggermanager/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  dependencies = [ pycolorecho ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "pyloggermanager" ];
> +
> +  meta = {
> +    description = "vital logging framework for Python applications";

I changed it to
```suggestion
    description = "Logging framework for Python applications";
```
