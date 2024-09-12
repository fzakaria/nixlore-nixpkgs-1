From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.desktop-notifier: 5.0.1 -> 6.0.0
Date: Thu, 12 Sep 2024 01:38:19 +0000
Message-ID: <341155.rc1755962544@nixpkgs.nixlore.dev>
In-Reply-To: <341155.patch.fd693b3fd254@nixpkgs.nixlore.dev>
References: <341155@nixpkgs.nixlore.dev> <341155.patch.fd693b3fd254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341155#discussion_r1755962544
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/desktop-notifier/default.nix b/pkgs/development/python-modules/desktop-notifier/default.nix
> @@ -21,14 +22,17 @@ buildPythonPackage rec {
>      owner = "SamSchott";
>      repo = pname;

```suggestion
    repo = "desktop-notifier";
```
#277994
