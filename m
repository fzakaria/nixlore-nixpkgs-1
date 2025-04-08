From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.colcon-argcomplete: init at 0.3.3
Date: Tue, 08 Apr 2025 17:27:13 +0000
Message-ID: <397139.rc2033708701@nixpkgs.nixlore.dev>
In-Reply-To: <397139.patch.7ebc598a9695@nixpkgs.nixlore.dev>
References: <397139@nixpkgs.nixlore.dev> <397139.patch.7ebc598a9695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397139#discussion_r2033708701
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-argcomplete/default.nix b/pkgs/development/python-modules/colcon-argcomplete/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "colcon-argcomplete";
> +  version = "0.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "colcon";
> +    repo = pname;
> +    rev = version;

```suggestion
    repo = "colcon-argcomplete";
    tag = version;
```
