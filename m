From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma-agent: 0.3.2 -> 0.3.2-unstable-2024-11-16
Date: Tue, 15 Jul 2025 23:36:03 +0000
Message-ID: <423149.rc2208899060@nixpkgs.nixlore.dev>
In-Reply-To: <423149.patch.c76fa2a81530@nixpkgs.nixlore.dev>
References: <423149@nixpkgs.nixlore.dev> <423149.patch.c76fa2a81530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423149#discussion_r2208899060
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figma-agent/package.nix b/pkgs/by-name/fi/figma-agent/package.nix
> @@ -6,23 +6,19 @@
> [...]
> +  version = "0.3.2-unstable-2024-11-16";
>  
>    src = fetchFromGitHub {
>      owner = "neetly";
>      repo = "figma-agent-linux";
> -    tag = version;
> -    sha256 = "sha256-iXLQOc8gomOik+HIIoviw19II5MD6FM0W5DT3aqtIcM=";
> +    rev = "main";

? use commit hash here.
