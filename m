From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update py3dns
Date: Fri, 25 Oct 2024 18:11:22 +0000
Message-ID: <351242.rc1817164283@nixpkgs.nixlore.dev>
In-Reply-To: <351242.patch.ca235391cf02@nixpkgs.nixlore.dev>
References: <351242@nixpkgs.nixlore.dev> <351242.patch.ca235391cf02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351242#discussion_r1817164283
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3dns/default.nix b/pkgs/development/python-modules/py3dns/default.nix
> @@ -2,24 +2,20 @@
> [...]
> -  format = "setuptools";
> +  version = "4.0.2";
> +  format = "pyproject";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1r25f0ys5p37bhld7m7n4gb0lrysaym3w318w2f8bncq7r3d81qz";
> +    sha256 = "sha256-mGUugOzsFDxg948OazQWMcqadWDt2N3fyGTAKQJhijk=";

```suggestion
    hash = "sha256-mGUugOzsFDxg948OazQWMcqadWDt2N3fyGTAKQJhijk=";
```
