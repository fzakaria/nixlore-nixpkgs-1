From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_git-sync:_unstable-2022-03-20_=E2=86=92_unstabl?= =?utf-8?q?e-2024-02-15_(#352760)?=
Date: Fri, 01 Nov 2024 10:52:10 +0000
Message-ID: <352779.rc1825694550@nixpkgs.nixlore.dev>
In-Reply-To: <352779.patch.9d9d717c3c35@nixpkgs.nixlore.dev>
References: <352779@nixpkgs.nixlore.dev> <352779.patch.9d9d717c3c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352779#discussion_r1825694550
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-sync/default.nix b/pkgs/applications/version-management/git-sync/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "git-sync";
> -  version = "unstable-2022-03-20";
> +  version = "unstable-2024-02-15";

```suggestion
  version = "0-unstable-2024-02-15";
```
This is the new recommended version scheme.
