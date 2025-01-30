From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Thu, 30 Jan 2025 20:53:55 +0000
Message-ID: <378105.rc1936276658@nixpkgs.nixlore.dev>
In-Reply-To: <378105.r2585023941@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev> <378105.r2585023941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#discussion_r1936276658
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18325,4 +18325,6 @@ with pkgs;
>    wings = callPackage ../by-name/wi/wings/package.nix {
>      erlang = erlang_25;
>    };
> +
> +  leo = callPackage ../development/interpreters/leo { };

```suggestion
```

New packages should go to [`pkgs/by-name/`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name)
