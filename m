From: "jatcwang" <jatcwang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Wed, 18 Sep 2024 18:42:16 +0000
Message-ID: <337451.rc1765539842@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1765435963@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1765435963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1765539842
X-GitHub-Login: jatcwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instant-scala/package.nix b/pkgs/by-name/in/instant-scala/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 instant-scala $out/bin/instant-scala
> +  '';
> +
> +  meta = {
> +    description = "Write Scala scripts that starts instantly using scala-cli and GraalVM";
> +    homepage = "https://github.com/jatcwang/instant-scala";
> +    changelog = "https://github.com/jatcwang/instant-scala/releases/${finalAttrs.version}";

Updated!
