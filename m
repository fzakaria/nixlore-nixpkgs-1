From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: wrap with x11 libraries
Date: Wed, 28 Feb 2024 02:20:04 +0000
Message-ID: <290409.rc1505246649@nixpkgs.nixlore.dev>
In-Reply-To: <290409.patch.a2b25216032f@nixpkgs.nixlore.dev>
References: <290409@nixpkgs.nixlore.dev> <290409.patch.a2b25216032f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290409#discussion_r1505246649
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
> @@ -5,31 +5,40 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "onagre";
> -  version = "1.0.0-alpha.0";
> +  version = "1.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "oknozor";
>      repo = pname;

```suggestion
    repo = "onagre";
```

https://github.com/NixOS/nixpkgs/issues/277994
