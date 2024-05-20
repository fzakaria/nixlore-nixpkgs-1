From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bend: init at 0.2.9
Date: Mon, 20 May 2024 06:30:52 +0000
Message-ID: <312972.rc1606310948@nixpkgs.nixlore.dev>
In-Reply-To: <312972.rc1606159304@nixpkgs.nixlore.dev>
References: <312972@nixpkgs.nixlore.dev> <312972.rc1606159304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312972#discussion_r1606310948
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bend/package.nix b/pkgs/by-name/be/bend/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = with lib; {
> +    description =
> +      "Bend is a massively parallel, high-level programming language.";
> +    homepage = "https://higherorderco.com/";
> +    license = licenses.asl20;
> +    mainProgram = "bend";
> +    maintainers = with maintainers; [ k3yss ];
> +    platforms = platforms.linux;

```suggestion
```

It works for me on aarch64-darwin.
