From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sat, 30 Mar 2024 00:04:01 +0000
Message-ID: <300051.rc1544965947@nixpkgs.nixlore.dev>
In-Reply-To: <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1544965947
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vdhcoapp/filepicker.nix b/pkgs/by-name/vd/vdhcoapp/filepicker.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "1.0.1";
> +  srchash = "sha256-7sRzf3SA9RSBf4O36olXgka8c6Bufdb0qsuTofVe55s=";
> +
> +  src = fetchFromGitHub {
> +    owner = "paulrouget";
> +    repo = "static-filepicker";
> +    rev = "v${version}";
> +    hash = srchash;

```suggestion

  src = fetchFromGitHub {
    owner = "paulrouget";
    repo = "static-filepicker";
    rev = "v${version}";
    hash = "sha256-7sRzf3SA9RSBf4O36olXgka8c6Bufdb0qsuTofVe55s=";
```

needless indirection.
