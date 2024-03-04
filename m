From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-music-kontrollers.mephisto: 0.16.0 -> 0.18.2, fix build
Date: Mon, 04 Mar 2024 23:49:23 +0000
Message-ID: <293048.rc1511949832@nixpkgs.nixlore.dev>
In-Reply-To: <293048.patch.f6b8f214772e@nixpkgs.nixlore.dev>
References: <293048@nixpkgs.nixlore.dev> <293048.patch.f6b8f214772e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293048#discussion_r1511949832
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-music-kontrollers/mephisto.nix b/pkgs/applications/audio/open-music-kontrollers/mephisto.nix
> @@ -1,17 +1,50 @@
> [...]
> -  version = "0.16.0";
> +  version = "0.18.2";
>  
> -  sha256 = "0vgr3rsvdj4w0xpc5iqpvyqilk42wr9zs8bg26sfv3f2wi4hb6gx";
> +  src = fetchFromSourcehut {
> +    domain = "open-music-kontrollers.ch";
> +    owner = "~hp";
> +    repo = "mephisto";

```suggestion
    repo = "mephisto.lv2";
```
