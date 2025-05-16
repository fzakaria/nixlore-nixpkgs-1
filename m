From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuistash: init at 0.7.1
Date: Fri, 16 May 2025 10:36:40 +0000
Message-ID: <405939.rc2092801307@nixpkgs.nixlore.dev>
In-Reply-To: <405939.rc2092685925@nixpkgs.nixlore.dev>
References: <405939@nixpkgs.nixlore.dev> <405939.rc2092685925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405939#discussion_r2092801307
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuistash/package.nix b/pkgs/by-name/tu/tuistash/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "Terminal User Interface for Logstash";
> +    homepage = "https://github.com/edmocosta/tuistash";
> +    changelog = "https://github.com/edmocosta/tuistash/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = [ lib.licenses.asl20 ];
> +    maintainers = [ lib.maintainers.kpbaks ];
> +    mainProgram = "tuistash";
> +    platforms = lib.platforms.all;

Does `meta.platforms` default to `lib.platforms.all` if not specified?
