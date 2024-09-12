From: "jatcwang" <jatcwang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Thu, 12 Sep 2024 19:00:17 +0000
Message-ID: <337451.rc1757414863@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1743697055@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1743697055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1757414863
X-GitHub-Login: jatcwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/instant-scala/default.nix b/pkgs/development/tools/misc/instant-scala/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ${pname} $out/bin/${pname}
> +    chmod +x $out/bin/${pname}
> +  '';
> +
> +  meta = with lib; {

done
