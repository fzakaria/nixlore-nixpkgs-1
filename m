From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bemenu: 0.6.17 -> 0.6.19
Date: Sat, 03 Feb 2024 15:54:56 +0000
Message-ID: <286087.rc1477085808@nixpkgs.nixlore.dev>
In-Reply-To: <286087.patch.808235b21fcb@nixpkgs.nixlore.dev>
References: <286087@nixpkgs.nixlore.dev> <286087.patch.808235b21fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286087#discussion_r1477085808
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemenu/default.nix b/pkgs/applications/misc/bemenu/default.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "0.6.19";
>  
>    src = fetchFromGitHub {
>      owner = "Cloudef";
>      repo = finalAttrs.pname;
>      rev = finalAttrs.version;
> -    sha256 = "sha256-HfA8VtYP8YHMQNXrg3E6IwX7rR3rp/gyE62InsddjZE=";
> +    sha256 = "sha256-k7xpMZUANacW/Qw7PSt+6XMPshSkmTHh/OGQlu7nmKY=";

```suggestion
    hash  = "sha256-k7xpMZUANacW/Qw7PSt+6XMPshSkmTHh/OGQlu7nmKY=";
```
