From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mev-boost: init at 1.6
Date: Fri, 10 Nov 2023 20:35:45 +0000
Message-ID: <266712.rc1389889403@nixpkgs.nixlore.dev>
In-Reply-To: <266712.r1725585995@nixpkgs.nixlore.dev>
References: <266712@nixpkgs.nixlore.dev> <266712.r1725585995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266712#discussion_r1389889403
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/mev-boost/default.nix b/pkgs/applications/blockchains/mev-boost/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorHash = "sha256-xw3xVbgKUIDXu4UQD5CGftON8E4o1u2FcrPo3n6APBE=";
> +
> +  meta = with lib; {
> +    description = "Ethereum block-building middleware";
> +    homepage = "https://github.com/flashbots/mev-boost";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ekimber ];
> +    platforms = platforms.unix;

Does this have and actual binary to run as a standalone program? If so you should add the meta tag `mainProgram = <binary-name>`
