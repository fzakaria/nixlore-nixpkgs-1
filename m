From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnulib: 20210702 -> 20231109
Date: Fri, 10 Nov 2023 11:38:51 +0000
Message-ID: <266557.rc1389289058@nixpkgs.nixlore.dev>
In-Reply-To: <266557.patch.07b8ca7ea175@nixpkgs.nixlore.dev>
References: <266557@nixpkgs.nixlore.dev> <266557.patch.07b8ca7ea175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266557#discussion_r1389289058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
> @@ -40,6 +40,7 @@ stdenv.mkDerivation {
>    meta = with lib; {
>      description = "Central location for code to be shared among GNU packages";
>      homepage = "https://www.gnu.org/software/gnulib/";
> +    changelog = "https://git.savannah.gnu.org/gitweb/?p=${pname}.git;a=blob;f=ChangeLog";

```suggestion
    changelog = "https://git.savannah.gnu.org/gitweb/?p=gnulib.git;a=blob;f=ChangeLog";
```
