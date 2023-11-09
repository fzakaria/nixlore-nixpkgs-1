From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Thu, 09 Nov 2023 01:52:07 +0000
Message-ID: <266099.rc1387390244@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.290bc1fbe085@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.290bc1fbe085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1387390244
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7119,6 +7119,8 @@ self: super: with self; {
>  
>    mutf8 = callPackage ../development/python-modules/mutf8 { };
>  
> +  mujoco = callPackage ../development/python-modules/mujoco { };

```suggestion
  mujoco = callPackage ../development/python-modules/mujoco {
    inherit (pkgs) mujoco;
  };
```
