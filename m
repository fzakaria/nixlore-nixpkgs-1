From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intentrace: init at 0.2.4
Date: Sat, 09 Nov 2024 20:17:00 +0000
Message-ID: <354843.rc1835513410@nixpkgs.nixlore.dev>
In-Reply-To: <354843.patch.48d9ef212d12@nixpkgs.nixlore.dev>
References: <354843@nixpkgs.nixlore.dev> <354843.patch.48d9ef212d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354843#discussion_r1835513410
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intentrace/package.nix b/pkgs/by-name/in/intentrace/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A prettified Linux syscall tracing tool";
> +    homepage = "https://github.com/sectordistrict/intentrace";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "intentrace";
> +    maintainers = with maintainers; [ cloudripper ];

You also need to add yourself to maintainer-list.nix :)
