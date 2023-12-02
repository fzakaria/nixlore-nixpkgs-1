From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.222.0 -> 0.223.2
Date: Sat, 02 Dec 2023 04:55:37 +0000
Message-ID: <271594.rc1412723371@nixpkgs.nixlore.dev>
In-Reply-To: <271594.patch.8339ce0e0f64@nixpkgs.nixlore.dev>
References: <271594@nixpkgs.nixlore.dev> <271594.patch.8339ce0e0f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271594#discussion_r1412723371
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.223.2";
>  
>    src = fetchFromGitHub {
>      owner = "facebook";
>      repo = "flow";
>      rev = "v${version}";
> -    sha256 = "sha256-IOy6zsDGUfiSeOalQnku/4uNyjqpz2bMcpmf7Vq9fyI=";
> +    sha256 = "sha256-vjsqQuQxTywSx4c0lnDKrrNr5hfFog9UurhIctq14f4=";

```suggestion
    hash = "sha256-vjsqQuQxTywSx4c0lnDKrrNr5hfFog9UurhIctq14f4=";
```
