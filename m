From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mdbook-epub:_unstable-2022-12-25_=E2=86=92_0.4.?= =?utf-8?q?37?=
Date: Wed, 17 Apr 2024 18:55:00 +0000
Message-ID: <301959.rc1569335153@nixpkgs.nixlore.dev>
In-Reply-To: <301959.patch.7db787d926e1@nixpkgs.nixlore.dev>
References: <301959@nixpkgs.nixlore.dev> <301959.patch.7db787d926e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301959#discussion_r1569335153
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-epub/default.nix b/pkgs/tools/text/mdbook-epub/default.nix
> @@ -2,34 +2,24 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "michael-f-bryan";
> -    repo = pname;
> -    rev = "2e1e48d0d1a1b4c1b0f866267e6666b41c598225";
> -    hash = "sha256-wjn/7dv/Z2OmwvH/XaEeCz/JOvJWlMJ60q5qozzOEWY=";
> +    repo = "mdbook-epub";
> +    rev = "refs/tags/${version}";

```suggestion
    rev = "${version}";
```
