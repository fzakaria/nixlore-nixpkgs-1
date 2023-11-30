From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: unstable-2022-08-15 -> unstable-2023-11-06
Date: Thu, 30 Nov 2023 20:19:49 +0000
Message-ID: <271169.rc1411217984@nixpkgs.nixlore.dev>
In-Reply-To: <271169.patch.e763745e5af2@nixpkgs.nixlore.dev>
References: <271169@nixpkgs.nixlore.dev> <271169.patch.e763745e5af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271169#discussion_r1411217984
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ycmd/default.nix b/pkgs/development/tools/misc/ycmd/default.nix
> @@ -9,15 +9,15 @@
> [...]
>    # required for third_party directory creation
>    src = fetchFromGitHub {
>      owner = "ycm-core";
>      repo = "ycmd";
> -    rev = "323d4b60f077bd07945f25a60c4584843ca851fb";
> -    sha256 = "sha256-5IpXMQc3QIkKJkUrOPSRzciLvL1nhQw6wlP+pVnIucE=";
> +    rev = "0607eed2bc211f88f82657b7781f4fe66579855b";
> +    sha256 = "sha256-SzEcMQ4lX7NL2/g9tuhA6CaZ8pX/DGs7Fla/gr+RcOU=";

```suggestion
    hash = "sha256-SzEcMQ4lX7NL2/g9tuhA6CaZ8pX/DGs7Fla/gr+RcOU=";
```
