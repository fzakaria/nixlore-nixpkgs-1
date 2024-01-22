From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsnes-hd: pull upstream `gcc-13` fix
Date: Mon, 22 Jan 2024 12:39:44 +0000
Message-ID: <282871.rc1461802659@nixpkgs.nixlore.dev>
In-Reply-To: <282871.patch.4eead0f5ef48@nixpkgs.nixlore.dev>
References: <282871@nixpkgs.nixlore.dev> <282871.patch.4eead0f5ef48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282871#discussion_r1461802659
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix b/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix
> @@ -36,6 +36,14 @@ stdenv.mkDerivation {
>      # be set to $out, so this will result in the .app ending up in the
>      # Applications directory in the current nix profile.
>      ./macos-copy-app-to-prefix.patch
> +
> +    # Fix build against gcc-13:
> +    #   https://github.com/DerKoun/bsnes-hd/pull/124

```suggestion
    #  https://github.com/DerKoun/bsnes-hd/pull/124
```

optional
