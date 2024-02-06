From: "milomg" <milomg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoof: init at 2.0.4
Date: Tue, 06 Feb 2024 20:57:59 +0000
Message-ID: <285855.rc1480532525@nixpkgs.nixlore.dev>
In-Reply-To: <285855.rc1479616960@nixpkgs.nixlore.dev>
References: <285855@nixpkgs.nixlore.dev> <285855.rc1479616960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285855#discussion_r1480532525
X-GitHub-Login: milomg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoof/package.nix b/pkgs/by-name/sp/spoof/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  npmFlags = [ "--ignore-scripts" ];
> +
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    description = "Easily spoof your MAC address in OS X & Linux";
> +    homepage = "http://feross.org/spoofmac/";

Switched to github link because website is more for the old python version
