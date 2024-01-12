From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritz-exporter: init at 2.3.1
Date: Fri, 12 Jan 2024 22:51:42 +0000
Message-ID: <280595.rc1450993852@nixpkgs.nixlore.dev>
In-Reply-To: <280595.rc1450962418@nixpkgs.nixlore.dev>
References: <280595@nixpkgs.nixlore.dev> <280595.rc1450962418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280595#discussion_r1450993852
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fritz-exporter/package.nix b/pkgs/by-name/fr/fritz-exporter/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/pdreker/fritz_exporter/blob/${src.rev}/CHANGELOG.md";
> +    description = "Prometheus exporter for Fritz!Box home routers";
> +    homepage = "https://github.com/pdreker/fritz_exporter";
> +    license = lib.licenses.asl20;
> +    mainProgram = "fritzexporter";
> +    maintainers = with lib.maintainers; [ ];

yes, please add me as a maintainer, my maintainer name is `marie`
i'll try to test this package tomorrow
