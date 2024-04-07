From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-unfmt: init at 0.3.3
Date: Sun, 07 Apr 2024 16:22:07 +0000
Message-ID: <302384.rc1555005356@nixpkgs.nixlore.dev>
In-Reply-To: <302384.patch.4818458b24ab@nixpkgs.nixlore.dev>
References: <302384@nixpkgs.nixlore.dev> <302384.patch.4818458b24ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302384#discussion_r1555005356
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-unfmt/package.nix b/pkgs/by-name/ca/cargo-unfmt/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  outputs = [ "out" ];
> +
> +  meta = with lib; {
> +    description = "Unformat code into perfect rectangles";
> +    license = licenses.gpl3;
> +    mainProgram = "cargo-unfmt";
> +    maintainers = with maintainers; [ cafkafk ];
> +    platforms = platforms.unix ++ platforms.windows;

```suggestion
```

I'd recommend removing this line so every platform that has rust support can use it. Mentioning windows here looks weird.
