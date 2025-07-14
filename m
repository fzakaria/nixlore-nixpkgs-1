From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.100.1 -> 1.101.2
Date: Mon, 14 Jul 2025 11:45:03 +0000
Message-ID: <424639.rc2204695952@nixpkgs.nixlore.dev>
In-Reply-To: <424639.patch.3b660e193f08@nixpkgs.nixlore.dev>
References: <424639@nixpkgs.nixlore.dev> <424639.patch.3b660e193f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424639#discussion_r2204695952
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,18 +17,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "n8n";
> -  version = "1.100.1";
> +  version = "1.101.2";

Can we directly skip to [1.102.0](https://github.com/n8n-io/n8n/releases/tag/n8n%401.102.0) ? It fixes [the credentials error](https://github.com/n8n-io/n8n/issues/16254#issuecomment-3035238914) preventing us from running their demo with google sheets.
