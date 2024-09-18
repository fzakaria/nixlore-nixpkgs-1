From: "jatcwang" <jatcwang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Wed, 18 Sep 2024 08:31:16 +0000
Message-ID: <337451.rc1764627068@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1762190843@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1762190843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1764627068
X-GitHub-Login: jatcwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instant-scala/package.nix b/pkgs/by-name/in/instant-scala/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = {
> +    description = "Write Scala scripts that starts instantly using scala-cli and GraalVM";
> +    homepage = "https://github.com/jatcwang/instant-scala";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainer.jatcwang ];
> +    mainProgram = "instant-scala";
> +    platforms = lib.platforms.unix;

removed
