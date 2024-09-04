From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Wed, 04 Sep 2024 12:32:04 +0000
Message-ID: <337451.rc1743697223@nixpkgs.nixlore.dev>
In-Reply-To: <337451.r2280025837@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.r2280025837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1743697223
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/instant-scala/default.nix b/pkgs/development/tools/misc/instant-scala/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cp ${pname} $out/bin/${pname}
> +    chmod +x $out/bin/${pname}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Write Scala scripts that starts instantly using scala-cli and GraalVM";
> +    homepage = "https://github.com/jatcwang/${pname}";
> +    license = licenses.asl20; # Choose appropriate license

changelog
