From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: apply upstream sixel patch
Date: Sat, 29 Jun 2024 16:16:01 +0000
Message-ID: <323347.rc1659888352@nixpkgs.nixlore.dev>
In-Reply-To: <323347.patch.55bb26cb734e@nixpkgs.nixlore.dev>
References: <323347@nixpkgs.nixlore.dev> <323347.patch.55bb26cb734e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323347#discussion_r1659888352
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
> @@ -48,6 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/tmux/tmux/commit/4f5a944ae3e8f7a230054b6c0b26f423fa738e71.patch";
>        hash = "sha256-HlUeU5ZicPe7Ya8A1HpunxfVOE2BF6jOHq3ZqTuU5RE=";
>      })
> +    # https://github.com/tmux/tmux/issues/3983
> +    # fix tmux crashing when neovim is used in a ssh session
> +    (fetchpatch{

```suggestion
    (fetchpatch {
```
