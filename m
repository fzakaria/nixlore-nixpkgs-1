From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nng: 1.6.0-prerelease -> 1.6.0
Date: Mon, 27 Nov 2023 05:47:53 +0000
Message-ID: <270351.rc1405642096@nixpkgs.nixlore.dev>
In-Reply-To: <270351.patch.fb613a967e6d@nixpkgs.nixlore.dev>
References: <270351@nixpkgs.nixlore.dev> <270351.patch.fb613a967e6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270351#discussion_r1405642096
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nng/default.nix b/pkgs/development/libraries/nng/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "nanomsg";
>      repo = "nng";
> -    rev = "a54820ff0e1b74554c7f649e8386ee8c4ecd98f5";
> -    sha256 = "sha256-4Vj8nf3c45Y8LJ79YUOrNAAGMmfygdPtAJrs+JuFiUM=";
> +    rev = "v${version}";
> +    sha256 = "sha256-Kq8QxPU6SiTk0Ev2IJoktSPjVOlAS4/e1PQvw2+e8UA=";

```suggestion
    hash = "sha256-Kq8QxPU6SiTk0Ev2IJoktSPjVOlAS4/e1PQvw2+e8UA=";
```
