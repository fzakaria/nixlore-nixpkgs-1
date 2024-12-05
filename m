From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.streamlit: 1.40.1 -> 1.41.1
Date: Thu, 05 Dec 2024 14:19:51 +0000
Message-ID: <361868.rc1871470376@nixpkgs.nixlore.dev>
In-Reply-To: <361868.patch.e5e881e12b9c@nixpkgs.nixlore.dev>
References: <361868@nixpkgs.nixlore.dev> <361868.patch.e5e881e12b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361868#discussion_r1871470376
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamlit/default.nix b/pkgs/development/python-modules/streamlit/default.nix
> @@ -28,14 +28,14 @@
>  
>  buildPythonPackage rec {
>    pname = "streamlit";
> -  version = "1.40.1";
> +  version = "1.40.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
