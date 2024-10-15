From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyqt6: 6.7.0.dev2404081550 -> 6.8.0.dev2410061818
Date: Tue, 15 Oct 2024 23:02:20 +0000
Message-ID: <348697.rc1802110617@nixpkgs.nixlore.dev>
In-Reply-To: <348697.patch.a4307a33c041@nixpkgs.nixlore.dev>
References: <348697@nixpkgs.nixlore.dev> <348697.patch.a4307a33c041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348697#discussion_r1802110617
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
> @@ -15,15 +16,18 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-iIVHsBi7JMNq3tUZ6T0+UT1MaqC6VbfMGv+9Rc8Qdiw=";
> +    hash = "sha256-f8lZ5I5uxdWvi9Am9p9eJNCLPLirs0IXb1q4AwzAfXo=";
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
