From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata-language-server: init at 1.0.0
Date: Sat, 12 Jul 2025 19:56:06 +0000
Message-ID: <424553.rc2202895601@nixpkgs.nixlore.dev>
In-Reply-To: <424553.patch.c879f4d775d0@nixpkgs.nixlore.dev>
References: <424553@nixpkgs.nixlore.dev> <424553.patch.c879f4d775d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424553#discussion_r2202895601
X-GitHub-Login: iamanaws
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

```suggestion
    hash = "sha256-4V98VHe44hBPjJ7uZuVXr7QMmeS6C6mgeJH2ZYQ1nPk=";
```
