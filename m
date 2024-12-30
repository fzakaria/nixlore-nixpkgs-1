From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.periodiq: 0.12.1 -> 0.13.0
Date: Mon, 30 Dec 2024 20:52:39 +0000
Message-ID: <369382.rc1899786034@nixpkgs.nixlore.dev>
In-Reply-To: <369382.patch.8fc8a565fc82@nixpkgs.nixlore.dev>
References: <369382@nixpkgs.nixlore.dev> <369382.patch.8fc8a565fc82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369382#discussion_r1899786034
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/periodiq/default.nix b/pkgs/development/python-modules/periodiq/default.nix
> @@ -22,14 +22,13 @@ buildPythonPackage rec {
>      owner = "bersace";
>      repo = "periodiq";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
