From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicksand: init at 2.0-unstable-2021-01-15
Date: Wed, 18 Oct 2023 10:49:10 +0000
Message-ID: <261518.rc1363662168@nixpkgs.nixlore.dev>
In-Reply-To: <261518.patch.c470e6c89783@nixpkgs.nixlore.dev>
References: <261518@nixpkgs.nixlore.dev> <261518.patch.c470e6c89783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261518#discussion_r1363662168
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quicksand/package.nix b/pkgs/by-name/qu/quicksand/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -Dm444 fonts/statics/*.ttf -t $out/share/fonts/quicksand/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/andrew-paglinawan/QuicksandFamily";
> +    description = "A sans serif font designed using geometric shapes.";

```suggestion
    description = "A sans serif font designed using geometric shapes";
```

LGTM otherwise.
