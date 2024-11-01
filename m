From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.langchain-openai: 0.3.6 -> 0.3.15
Date: Fri, 01 Nov 2024 18:40:45 +0000
Message-ID: <352859.rc1826174015@nixpkgs.nixlore.dev>
In-Reply-To: <352859.patch.a3e15f81cd26@nixpkgs.nixlore.dev>
References: <352859@nixpkgs.nixlore.dev> <352859.patch.a3e15f81cd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352859#discussion_r1826174015
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
> @@ -28,14 +28,14 @@
>  
>  buildPythonPackage rec {
>    pname = "langchain-openai";
> -  version = "0.3.6";
> +  version = "0.3.15";

```suggestion
  version = "0.2.5";
```
The previous change (to 0.3.6) was incorrect. See https://github.com/langchain-ai/langchain/releases

#350758 should have fixed this three days ago
