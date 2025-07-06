From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.certifi: 2025.4.26 -> 2025.6.15
Date: Sun, 06 Jul 2025 22:15:35 +0000
Message-ID: <420216.rc2188669414@nixpkgs.nixlore.dev>
In-Reply-To: <420216.patch.2dab99bada5a@nixpkgs.nixlore.dev>
References: <420216@nixpkgs.nixlore.dev> <420216.patch.2dab99bada5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420216#discussion_r2188669414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
> @@ -10,16 +10,16 @@
> [...]
> +  version = "2025.06.15";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.6";
> +  disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = pname;

```suggestion
    owner = "certifi";
```
