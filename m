From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playerctl: enable zsh completions
Date: Wed, 11 Sep 2024 12:27:36 +0000
Message-ID: <341057.rc1754336430@nixpkgs.nixlore.dev>
In-Reply-To: <341057.patch.0097acf56720@nixpkgs.nixlore.dev>
References: <341057@nixpkgs.nixlore.dev> <341057.patch.0097acf56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341057#discussion_r1754336430
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/playerctl/default.nix b/pkgs/tools/audio/playerctl/default.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
>  
>    mesonFlags = [
>      "-Dbash-completions=true"
> +    "-Dzsh-completions=true"

```suggestion
    (lib.mesonBool "bash-completions" true)
    (lib.mesonBool "zsh-completions" true)
```
