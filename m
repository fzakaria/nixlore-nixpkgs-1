From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Sat, 24 May 2025 10:17:56 +0000
Message-ID: <409968.rc2105779353@nixpkgs.nixlore.dev>
In-Reply-To: <409968.rc2104420836@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev> <409968.rc2104420836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#discussion_r2105779353
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "tkinter-gl";
> +  version = "1.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.11";
> +
> +  src = fetchPypi {

```nix
# release of 1.0 version
rev = "6a8cd3af321738ed11bc067965a8e519bfc9dd41";
```
