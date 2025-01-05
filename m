From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuist: init at 4.38.2
Date: Sun, 05 Jan 2025 09:26:14 +0000
Message-ID: <369050.rc1903230536@nixpkgs.nixlore.dev>
In-Reply-To: <369050.rc1903229535@nixpkgs.nixlore.dev>
References: <369050@nixpkgs.nixlore.dev> <369050.rc1903229535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369050#discussion_r1903230536
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuist/package.nix b/pkgs/by-name/tu/tuist/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    mkdir -p $out/bin/
> +    ln -s $out/opt/tuist/tuist $out/bin/tuist
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {

https://github.com/user-attachments/assets/1e0ac676-e22f-4310-a57e-9e33d56f6ddd
It doesn't seem to work
