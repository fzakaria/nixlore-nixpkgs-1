From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiramisu: 2.0.20211107 -> 2.0-unstable-2023-03-29
Date: Sun, 07 Apr 2024 21:16:48 +0000
Message-ID: <302397.rc1555088279@nixpkgs.nixlore.dev>
In-Reply-To: <302397.patch.2b54af67e188@nixpkgs.nixlore.dev>
References: <302397@nixpkgs.nixlore.dev> <302397.patch.2b54af67e188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302397#discussion_r1555088279
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Sweets";
>      repo = pname;
> -    rev = version;
> -    sha256 = "1n1x1ybbwbanibw7b90k7v4cadagl41li17hz2l8s2sapacvq3mw";
> +    rev = "5dddd83abd695bfa15640047a97a08ff0a8d9f9b";
> +    sha256 = "sha256-owYk/YFwJbqO6/dbGKPE8SnmmH4KvH+o6uWptqQtpfI=";

```suggestion
    hash = "sha256-owYk/YFwJbqO6/dbGKPE8SnmmH4KvH+o6uWptqQtpfI=";
```

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub

> hash is currently preferred
