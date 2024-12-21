From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit-extras: init at 0.2.0
Date: Sat, 21 Dec 2024 15:30:24 +0000
Message-ID: <367067.rc1894646713@nixpkgs.nixlore.dev>
In-Reply-To: <367067.patch.302f9d9b6f07@nixpkgs.nixlore.dev>
References: <367067@nixpkgs.nixlore.dev> <367067.patch.302f9d9b6f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367067#discussion_r1894646713
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit-extras/package.nix b/pkgs/by-name/do/dooit-extras/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dooit,
> +  nix-update-script,
> +}:
> +let
> +  python3 = python311;
> +  version = "0.2.0";
> +in
> +python3.pkgs.buildPythonPackage {

```suggestion
python3.pkgs.buildPythonPackage rec {
```
