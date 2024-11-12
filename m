From: "cloudripper" <cloudripper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intentrace: init at 0.2.4
Date: Tue, 12 Nov 2024 15:32:16 +0000
Message-ID: <354843.rc1838312957@nixpkgs.nixlore.dev>
In-Reply-To: <354843.rc1838183479@nixpkgs.nixlore.dev>
References: <354843@nixpkgs.nixlore.dev> <354843.rc1838183479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354843#discussion_r1838312957
X-GitHub-Login: cloudripper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intentrace/package.nix b/pkgs/by-name/in/intentrace/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = {
> +    description = "Prettified Linux syscall tracing tool (like strace)";
> +    homepage = "https://github.com/sectordistrict/intentrace";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "intentrace";
> +    maintainers = with lib.maintainers; [ cloudripper ];

Sounds great!
