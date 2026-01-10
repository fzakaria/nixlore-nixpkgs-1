From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata-language-server: init at 1.0.0
Date: Sat, 10 Jan 2026 15:43:23 +0000
Message-ID: <424553.rc2678766382@nixpkgs.nixlore.dev>
In-Reply-To: <424553.patch.c879f4d775d0@nixpkgs.nixlore.dev>
References: <424553@nixpkgs.nixlore.dev> <424553.patch.c879f4d775d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424553#discussion_r2678766382
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suricata-language-server/package.nix b/pkgs/by-name/su/suricata-language-server/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +  suricata,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "suricata-language-server";
> +  version = "1.0.0";

[1.1.0 is out](https://github.com/StamusNetworks/suricata-language-server/releases/tag/v1.1.0) if you wanna bump
