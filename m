From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oterm: fix runtime error
Date: Fri, 10 Jan 2025 15:41:11 +0000
Message-ID: <371271.rc1910550955@nixpkgs.nixlore.dev>
In-Reply-To: <371271.rc1909905928@nixpkgs.nixlore.dev>
References: <371271@nixpkgs.nixlore.dev> <371271.rc1909905928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371271#discussion_r1910550955
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textualeffects/default.nix b/pkgs/development/python-modules/textualeffects/default.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  pythonOlder,
> +  python3Packages,

I don't know how to fix this then...

![image](https://github.com/user-attachments/assets/2b5cbfb2-7f2e-441f-bcf6-952ad07fa1dd)

and

![image](https://github.com/user-attachments/assets/020e8a8a-cec5-4c96-8479-0a7240e6e780)
