From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-injection-tester: init at dbcf85f
Date: Tue, 28 Jan 2025 08:25:23 +0000
Message-ID: <377489.rc1931716543@nixpkgs.nixlore.dev>
In-Reply-To: <377489@nixpkgs.nixlore.dev>
References: <377489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377489#discussion_r1931716543
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -963,6 +963,8 @@ with pkgs;
>  
>    bikeshed = python3Packages.callPackage ../applications/misc/bikeshed { };
>  
> +  command-injection-tester = python3Packages.callPackage ../applications/misc/command-injection-tester { };
> +

```suggestion
```

New packages should go to [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name)
