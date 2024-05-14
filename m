From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.metaphlan: init at 4.1.0
Date: Tue, 14 May 2024 15:56:26 +0000
Message-ID: <311463.rc1600288468@nixpkgs.nixlore.dev>
In-Reply-To: <311463.patch.45dec256b807@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev> <311463.patch.45dec256b807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463#discussion_r1600288468
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metaphlan-db/package.nix b/pkgs/by-name/me/metaphlan-db/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "Database files for MetaPhlAn";
> +    homepage = "https://github.com/biobakery/MetaPhlAn";
> +    license = licenses.cc0; # These are raw data files not covered under copyright law

Add the license to `lib/licenses.nix` in an additional commit in this PR.
