From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5: 5.1.6 -> 5.1.7
Date: Thu, 18 Jan 2024 10:40:22 +0000
Message-ID: <281749.rc1457254848@nixpkgs.nixlore.dev>
In-Reply-To: <281749.patch.18ee07b0ec1a@nixpkgs.nixlore.dev>
References: <281749@nixpkgs.nixlore.dev> <281749.patch.18ee07b0ec1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281749#discussion_r1457254848
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-table-extra.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-table-extra.nix
> @@ -10,13 +10,13 @@
> [...]
> +  version = "5.1.3";
>  
>    src = fetchFromGitHub {
>      owner = "fcitx";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-QkOEycKFDvrT+iOQM8/7JUb4iBlX7ZA9av5flZijNDI=";
> +    sha256 = "sha256-w4JFZvYFL3fHrDgZqYND2bl3lT9/O1GXgfOwR7WyzWY=";

```suggestion
    hash = "sha256-w4JFZvYFL3fHrDgZqYND2bl3lT9/O1GXgfOwR7WyzWY=";
```
