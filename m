From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.12.4-alpha
Date: Wed, 29 May 2024 19:08:04 +0000
Message-ID: <302886.rc1619357274@nixpkgs.nixlore.dev>
In-Reply-To: <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
References: <302886@nixpkgs.nixlore.dev> <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302886#discussion_r1619357274
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightning-terminal/default.nix b/pkgs/applications/blockchains/lightning-terminal/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    ls $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Lightning Terminal";
> +    homepage = "https://github.com/lightninglabs/lightning-terminal";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ HannahMR ];

missing `mainProgram`
