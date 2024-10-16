From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unyaffs: init at 0.9
Date: Wed, 16 Oct 2024 09:30:40 +0000
Message-ID: <348979.rc1802733585@nixpkgs.nixlore.dev>
In-Reply-To: <348979.patch.8f728739cf8e@nixpkgs.nixlore.dev>
References: <348979@nixpkgs.nixlore.dev> <348979.patch.8f728739cf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348979#discussion_r1802733585
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unyaffs/package.nix b/pkgs/by-name/un/unyaffs/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sed -i '54i #include <sys/sysmacros.h>' unyaffs.c
> +  '';
> +
> +  installPhase = ''
> +    install -D unyaffs -t $out/bin
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
