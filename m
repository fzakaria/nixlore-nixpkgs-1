From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tipp10: 3.2.1 -> 3.3.2, move to Qt6
Date: Thu, 16 May 2024 20:05:46 +0000
Message-ID: <312186.rc1603968885@nixpkgs.nixlore.dev>
In-Reply-To: <312186.patch.cd41959fd70e@nixpkgs.nixlore.dev>
References: <312186@nixpkgs.nixlore.dev> <312186.patch.cd41959fd70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312186#discussion_r1603968885
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tipp10/default.nix b/pkgs/applications/misc/tipp10/default.nix
> @@ -1,18 +1,18 @@
> [...]
> +  version = "3.3.2";
>  
>    src = fetchFromGitLab {
>      owner = "tipp10";
>      repo = "tipp10";
>      rev = "v${version}";
> -    sha256 = "4cxN2AnvYhZAMuA/qfmdLVICJNk6VCpRnfelbxYRvPg=";
> +    sha256 = "sha256-e0sWH4pT7ej9XGK/Sg9XMX2bMqcXqtSaYI7KBZTXvp4=";

```suggestion
    hash = "sha256-e0sWH4pT7ej9XGK/Sg9XMX2bMqcXqtSaYI7KBZTXvp4=";
```
