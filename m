From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_flood-for-transmission:_2024-05-18T08-04-58_?= =?utf-8?q?=E2=86=92_2024-11-16T12-26-17?=
Date: Tue, 24 Dec 2024 03:22:32 +0000
Message-ID: <356559.rc1896332594@nixpkgs.nixlore.dev>
In-Reply-To: <356559.patch.8cbb98b724e0@nixpkgs.nixlore.dev>
References: <356559@nixpkgs.nixlore.dev> <356559.patch.8cbb98b724e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356559#discussion_r1896332594
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
> @@ -1,21 +1,24 @@
> [...]
>    pname = "flood-for-transmission";
> -  version = "2024-05-18T08-04-58";
> +  version = "2024-11-16T12-26-17";
>  
>    src = fetchFromGitHub {
>      owner = "johman10";
>      repo = "flood-for-transmission";
>      rev = version;

```suggestion
    tag = version;
```
