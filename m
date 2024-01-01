From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmarc-report-converter: init at 0.6.5
Date: Mon, 01 Jan 2024 12:30:42 +0000
Message-ID: <277524.rc1439019472@nixpkgs.nixlore.dev>
In-Reply-To: <277524.rc1438938293@nixpkgs.nixlore.dev>
References: <277524@nixpkgs.nixlore.dev> <277524.rc1438938293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277524#discussion_r1439019472
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmarc-report-converter/package.nix b/pkgs/by-name/dm/dmarc-report-converter/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "dmarc-report-converter";
> +  version = "0.6.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "tierpod";
> +    repo = pname;

Done.
