From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.watchfiles: 0.22.0 -> 0.23.0
Date: Thu, 08 Aug 2024 22:31:50 +0000
Message-ID: <333277.rc1710374828@nixpkgs.nixlore.dev>
In-Reply-To: <333277.patch.b0d84318d38b@nixpkgs.nixlore.dev>
References: <333277@nixpkgs.nixlore.dev> <333277.patch.b0d84318d38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333277#discussion_r1710374828
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
> @@ -27,13 +27,13 @@ buildPythonPackage rec {
>      owner = "samuelcolvin";
>      repo = pname;

```suggestion
    repo = "watchfiles";
```
