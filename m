From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stu: init at 0.4.2
Date: Sat, 25 May 2024 14:24:09 +0000
Message-ID: <314539.rc1614700121@nixpkgs.nixlore.dev>
In-Reply-To: <314539.patch.f2bcf7aa6a96@nixpkgs.nixlore.dev>
References: <314539@nixpkgs.nixlore.dev> <314539.patch.f2bcf7aa6a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314539#discussion_r1614700121
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stu/package.nix b/pkgs/by-name/st/stu/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  testers,
> +}:
> +let
> +  version = "0.4.2";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "stu";
> +  version = version;

```suggestion
  inherit version;
```
