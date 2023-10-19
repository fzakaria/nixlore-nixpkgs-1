From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmolcas: 23.06 -> 23.10
Date: Thu, 19 Oct 2023 13:16:20 +0000
Message-ID: <262058.rc1365517408@nixpkgs.nixlore.dev>
In-Reply-To: <262058.patch.b36fb3932cd9@nixpkgs.nixlore.dev>
References: <262058@nixpkgs.nixlore.dev> <262058.patch.b36fb3932cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262058#discussion_r1365517408
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/openmolcas/default.nix b/pkgs/applications/science/chemistry/openmolcas/default.nix
> @@ -43,14 +43,15 @@ let
> [...]
>    src = fetchFromGitLab {
>      owner = "Molcas";
>      repo = "OpenMolcas";
>      # The tag keeps moving, fix a hash instead
> -    rev = "1cda3772686cbf99a4af695929a12d563c795ca2"; # 2023-06-12
> -    sha256 = "sha256-DLRQsRy2jt8V8q2sKmv2hLuKCuMihp/+zcMY/3sg1Fk=";
> +    rev = "c74317e68572d1da82fdce4210b005c2c1b1de53"; # 2023-09-25
> +    # sha256 = "sha256-DLRQsRy2jt8V8q2sKmv2hLuKCuMihp/+zcMY/3sg1Fk=";

```suggestion
```
