From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fixVersioneerSourcesHook: init
Date: Wed, 18 Jun 2025 18:53:22 +0000
Message-ID: <417859.rc2155280463@nixpkgs.nixlore.dev>
In-Reply-To: <417859.patch.fb340ffeeb67@nixpkgs.nixlore.dev>
References: <417859@nixpkgs.nixlore.dev> <417859.patch.fb340ffeeb67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417859#discussion_r2155280463
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/birch/default.nix b/pkgs/development/python-modules/birch/default.nix
> @@ -20,6 +21,7 @@ buildPythonPackage rec {
>      repo = "birch";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
