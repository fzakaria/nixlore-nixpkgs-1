From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutosvg: init at 0.0.7
Date: Wed, 04 Jun 2025 16:46:08 +0000
Message-ID: <410666.rc2127032844@nixpkgs.nixlore.dev>
In-Reply-To: <410666.rc2126341638@nixpkgs.nixlore.dev>
References: <410666@nixpkgs.nixlore.dev> <410666.rc2126341638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410666#discussion_r2127032844
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  patches = [
> +    # https://github.com/sammycage/plutosvg/pull/29
> +    ./0001-Emit-correct-pkg-config-file-if-paths-are-absolute.patch

No need @marcin-serwin, I've added a postInstall fix. Good work!
