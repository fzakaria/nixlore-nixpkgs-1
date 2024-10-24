From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-power: 1.2.1 -> 1.2.2
Date: Thu, 24 Oct 2024 21:54:16 +0000
Message-ID: <350954.rc1815734290@nixpkgs.nixlore.dev>
In-Reply-To: <350954.patch.e4ffba5803ba@nixpkgs.nixlore.dev>
References: <350954@nixpkgs.nixlore.dev> <350954.patch.e4ffba5803ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350954#discussion_r1815734290
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/system76-power/package.nix b/pkgs/by-name/sy/system76-power/package.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.2.2";
>  
>    src = fetchFromGitHub {
>      owner = "pop-os";
>      repo = "system76-power";
>      rev = version;
> -    sha256 = "sha256-kYDrSfpOuRigDX792w3hATXoxX6PWpYWXkxw9Q28P5s=";
> +    hash  = "sha256-Ju4xIWOf6m8z1fUSbzafKkyt9XXT8q1/8RukrhtswsE=";

```suggestion
    hash = "sha256-Ju4xIWOf6m8z1fUSbzafKkyt9XXT8q1/8RukrhtswsE=";
```
