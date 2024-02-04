From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoof: init at 2.0.4
Date: Sun, 04 Feb 2024 03:51:27 +0000
Message-ID: <285855.rc1477172212@nixpkgs.nixlore.dev>
In-Reply-To: <285855.patch.1bd37c817537@nixpkgs.nixlore.dev>
References: <285855@nixpkgs.nixlore.dev> <285855.patch.1bd37c817537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285855#discussion_r1477172212
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoof/package.nix b/pkgs/by-name/sp/spoof/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    description = "Easily spoof your MAC address in OS X & Linux";
> +    homepage = "http://feross.org/spoofmac/";
> +    license = lib.licenses.mit;
> +    mainProgram = "spoof";
> +    maintainers = with lib.maintainers; [ ];

Missing platforms
