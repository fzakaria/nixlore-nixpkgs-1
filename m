From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Tue, 07 May 2024 20:10:00 +0000
Message-ID: <309100.rc1593011131@nixpkgs.nixlore.dev>
In-Reply-To: <309100.rc1590401527@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.rc1590401527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1593011131
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +    mv $out/bin/nodeServer.js $out/bin/astro-ls
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "The Astro language server.";

Fixed
