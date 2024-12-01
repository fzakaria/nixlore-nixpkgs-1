From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhexedit2: init at 0.8.9
Date: Sun, 01 Dec 2024 20:11:22 +0000
Message-ID: <343340.rc1865001828@nixpkgs.nixlore.dev>
In-Reply-To: <343340.patch.07e0e431b1d3@nixpkgs.nixlore.dev>
References: <343340@nixpkgs.nixlore.dev> <343340.patch.07e0e431b1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343340#discussion_r1865001828
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    cp qhexedit $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Hex Editor for Qt";
> +    homepage = "https://github.com/Simsys/qhexedit2";

Let's add `changelog = ..` pointing to the github releases, too.
