From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] golangci-lint: 1.55.2 -> 1.56.1
Date: Mon, 12 Feb 2024 09:58:52 +0000
Message-ID: <287010.rc1485952041@nixpkgs.nixlore.dev>
In-Reply-To: <287010.patch.af4f3c8cf698@nixpkgs.nixlore.dev>
References: <287010@nixpkgs.nixlore.dev> <287010.patch.af4f3c8cf698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287010#discussion_r1485952041
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "1.56.1";
>  
>    src = fetchFromGitHub {
>      owner = "golangci";
>      repo = "golangci-lint";
>      rev = "v${version}";
> -    hash = "sha256-DO71wfDmCuziEcsme1g1uNIl3MswA+EkQcYzOYHbG+I=";
> +    hash = "sha256-6mwdDi9ltEKpDNa+GPEHiJdQO8csUg6MnuyiKQ03B80=";

```suggestion
    hash = "sha256-6mwdDi9ltEKpDNa+GPEHiJdQO8csUg6MnuyiKQ02B80=";
```

see the hash
