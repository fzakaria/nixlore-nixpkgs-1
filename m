From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsql-injection: init at 0.112
Date: Tue, 15 Apr 2025 13:32:08 +0000
Message-ID: <398510.rc2044551248@nixpkgs.nixlore.dev>
In-Reply-To: <398510.rc2043076484@nixpkgs.nixlore.dev>
References: <398510@nixpkgs.nixlore.dev> <398510.rc2043076484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398510#discussion_r2044551248
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsql-injection/package.nix b/pkgs/by-name/js/jsql-injection/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    url = "https://www.kali.org/tools/jsql/images/jsql-logo.svg";
> +    hash = "sha256-qjr+9gMGSdYqDT2SZFt4i3vISrMjqvAlBTt7U6raTLc=";
> +  };
> +
> +  pname = "jsql-injection";
> +  version = "0.111"; # ! Latest = v0.111
> +in
> +stdenv.mkDerivation {

Tested it and it works, Thanks so much for your help and effort getting me to understand how to do this properly
