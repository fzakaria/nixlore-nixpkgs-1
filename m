From: "HaskellHegemonie" <HaskellHegemonie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bato: init at 0.1.7
Date: Fri, 16 Aug 2024 22:27:50 +0000
Message-ID: <335246.rc1720416253@nixpkgs.nixlore.dev>
In-Reply-To: <335246.rc1720400355@nixpkgs.nixlore.dev>
References: <335246@nixpkgs.nixlore.dev> <335246.rc1720400355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335246#discussion_r1720416253
X-GitHub-Login: HaskellHegemonie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bato/package.nix b/pkgs/by-name/ba/bato/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = with pkgs; [ libnotify ];
> +
> +  meta = with lib; {
> +    description = "Small program to send battery notifications";
> +    homepage = "https://github.com/doums/bato";
> +    changelog = "https://github.com/doums/bato/releases/tag/v0.1.7";
> +    license = with licenses; [ mpl20 ];
> +    maintainers = [ ];

I don't plan on maintaining it
But I can take care of it for 1-2 release cycles, I guess
shouldn't recieve much updates
