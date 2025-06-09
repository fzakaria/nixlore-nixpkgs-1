From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Mon, 09 Jun 2025 17:11:41 +0000
Message-ID: <415265.rc2136106384@nixpkgs.nixlore.dev>
In-Reply-To: <415265.rc2135892155@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev> <415265.rc2135892155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#discussion_r2136106384
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icann-rdap/package.nix b/pkgs/by-name/ic/icann-rdap/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  meta = with lib; {
> +    description = "Official ICANN RDAP tools, containing cli client and server";
> +    mainProgram = "rdap";
> +    homepage = "https://github.com/icann/icann-rdap";
> +    license = licenses.mit;

fixed, nice catch!
