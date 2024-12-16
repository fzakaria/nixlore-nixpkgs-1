From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] sla2pdf: init at 0.0.1
Date: Mon, 16 Dec 2024 01:19:58 +0000
Message-ID: <365371.rc1886009677@nixpkgs.nixlore.dev>
In-Reply-To: <365371.rc1885781475@nixpkgs.nixlore.dev>
References: <365371@nixpkgs.nixlore.dev> <365371.rc1885781475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365371#discussion_r1886009677
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sla2pdf/package.nix b/pkgs/by-name/sl/sla2pdf/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "Convert Scribus SLA files to PDF from the command line";
> +    homepage = "https://github.com/sla2pdf-team/sla2pdf";
> +    license = with lib.licenses; [
> +      cc-by-40
> +      mpl20
> +    ];
> +    maintainers = with lib.maintainers; [ ob7 ];

I think it's there now, other PR recently merged:
https://github.com/NixOS/nixpkgs/blob/release-24.11/maintainers/maintainer-list.nix#L16194-L16200
https://github.com/NixOS/nixpkgs/blob/eb919d9300b6a18f8583f58aef16db458fbd7bec/maintainers/maintainer-list.nix#L16194
