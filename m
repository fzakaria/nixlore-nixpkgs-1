From: "SeineEloquenz" <SeineEloquenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traderepublic-portfolio-downloader: init at 0.18.0
Date: Thu, 06 Feb 2025 16:12:53 +0000
Message-ID: <379381.rc1945013622@nixpkgs.nixlore.dev>
In-Reply-To: <379381.rc1943712132@nixpkgs.nixlore.dev>
References: <379381@nixpkgs.nixlore.dev> <379381.rc1943712132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379381#discussion_r1945013622
X-GitHub-Login: SeineEloquenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix b/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "traderepublic-portfolio-downloader";
> +  version = "0.16.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dhojayev";
> +    repo = "traderepublic-portfolio-downloader";
> +    tag = "v${version}";
> +    sha256 = "sha256-tlrIYAJu8RXcvESKbdtJw4bkB6I+/gtvwAfjho8Fpt0=";

That's true, just fixed it. Surprised me that it used the old fixed output derivation though the tag changed. Guess I should have a look at how fetchFromGitHub is implemented.
