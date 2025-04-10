From: "dvcorreia" <dvcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-xmlstruct: init at 1.10.0
Date: Thu, 10 Apr 2025 11:35:21 +0000
Message-ID: <396928.rc2037143725@nixpkgs.nixlore.dev>
In-Reply-To: <396928.rc2036179985@nixpkgs.nixlore.dev>
References: <396928@nixpkgs.nixlore.dev> <396928.rc2036179985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396928#discussion_r2037143725
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-xmlstruct/package.nix b/pkgs/by-name/go/go-xmlstruct/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorHash = "sha256-dxnMWxcWu67FI833bFoxy+5s2ELp3gXisLiTACZRzGU=";
> +
> +  meta = {
> +    description = "Generate Go structs from multiple XML documents";
> +    mainProgram = "goxmlstruct";
> +    homepage = "https://github.com/twpayne/go-xmlstruct";
> +    changelog = "https://github.com/twpayne/go-xmlstruct/releases/tag/v${version}";

You're totally right! Also used the opportunity to add an install check
