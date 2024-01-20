From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polylux2pdfpc: init at 0.3.1
Date: Sat, 20 Jan 2024 10:45:31 +0000
Message-ID: <280525.rc1460364348@nixpkgs.nixlore.dev>
In-Reply-To: <280525.patch.75731aa67f67@nixpkgs.nixlore.dev>
References: <280525@nixpkgs.nixlore.dev> <280525.patch.75731aa67f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280525#discussion_r1460364348
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polylux2pdfpc/package.nix b/pkgs/by-name/po/polylux2pdfpc/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A tool to make pdfpc interpret slides created by polylux correctly";
> +    homepage = "https://github.com/andreasKroepelin/polylux/tree/main/pdfpc-extractor";
> +    mainProgram = "polylux2pdfpc";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.diogotcorreia ];

Could you please sort these attributes alphabetically?
