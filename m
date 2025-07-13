From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata-language-server: init at 1.0.0
Date: Sun, 13 Jul 2025 18:06:58 +0000
Message-ID: <424553.rc2203482096@nixpkgs.nixlore.dev>
In-Reply-To: <424553.rc2202895601@nixpkgs.nixlore.dev>
References: <424553@nixpkgs.nixlore.dev> <424553.rc2202895601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424553#discussion_r2203482096
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suricata-language-server/package.nix b/pkgs/by-name/su/suricata-language-server/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "1.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "StamusNetworks";
> +    repo = "suricata-language-server";
> +    tag = "v${version}";
> +    sha256 = "sha256-4V98VHe44hBPjJ7uZuVXr7QMmeS6C6mgeJH2ZYQ1nPk=";

Thanks!
