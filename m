From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousecape: init at 1813
Date: Tue, 26 Mar 2024 10:01:32 +0000
Message-ID: <299032.rc1538923077@nixpkgs.nixlore.dev>
In-Reply-To: <299032.rc1538793280@nixpkgs.nixlore.dev>
References: <299032@nixpkgs.nixlore.dev> <299032.rc1538793280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299032#discussion_r1538923077
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/mousecape/default.nix b/pkgs/os-specific/darwin/mousecape/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    mkdir -p $out/Applications
> +    mv Mousecape.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Hey! First of all, I want to thank you a lot for explaining things in a simple manner and providing me with resources. I'm still pretty new to Nix, so this is super helpful.

I have two questions, though. You say that I'm missing `meta.mainProgram`, which is true. But, when I looked at the other programs in the `darwin` folder, none of them have it. 🤔

Also, I'm curious, why remove `with lib;`? Isn't it better that way instead of having `with lib;` on every single property inside meta?
