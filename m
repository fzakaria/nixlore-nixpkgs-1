From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.2.3-unstable-2024-02-12_?= =?utf-8?q?=E2=86=92_2.2.4-unstable-2024-03-21?=
Date: Fri, 22 Mar 2024 11:41:15 +0000
Message-ID: <297808.rc1535448589@nixpkgs.nixlore.dev>
In-Reply-To: <297808.patch.8107bc55f46e@nixpkgs.nixlore.dev>
References: <297808@nixpkgs.nixlore.dev> <297808.patch.8107bc55f46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297808#discussion_r1535448589
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -22,13 +22,13 @@ callPackage ./generic.nix args {
>    # IMPORTANT: Always use a tagged release candidate or commits from the
>    # zfs-<version>-staging branch, because this is tested by the OpenZFS
>    # maintainers.
> -  version = "2.2.3-unstable-2024-02-12";
> -  rev = "4635453d9f06771678b2125d5b45852b4d2eb04f";
> +  version = "2.2.4-unstable-2024-03-21";

```suggestion
  version = "2.2.3-unstable-2024-03-21";
```

https://github.com/NixOS/nixpkgs/tree/a3ed7406349a9335cb4c2a71369b697cecd9d351/pkgs#package-naming

> Example: Given a project had its latest releases 2.2 in November 2021, and 3.0 in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release 2.2.1 would have version = "2.2-unstable-2022-03-15".
