From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec: init at 0-unstable-2015-03-06
Date: Sat, 25 May 2024 18:22:20 +0000
Message-ID: <314652.rc1614796628@nixpkgs.nixlore.dev>
In-Reply-To: <314652.r2079100026@nixpkgs.nixlore.dev>
References: <314652@nixpkgs.nixlore.dev> <314652.r2079100026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314652#discussion_r1614796628
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/srec/default.nix b/pkgs/development/embedded/srec/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cp srec2bin "$out/bin"
> +  '';
> +
> +  meta = {
> +    description = "Binaries to convert Motorola SREC (S-Record) hex files";
> +    homepage = "https://github.com/arkku/srec";
> +    license = lib.licenses.mit;
> +    platfroms = lib.platforms.linux;

```suggestion
    platfroms = lib.platforms.unix;
```

I was able to compile and run the program on `arch64-darwin`. Is there some reason why it should be Linux exclusive?
