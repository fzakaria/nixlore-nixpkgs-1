From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adif-multitool: init at 0.1.12-rc1
Date: Mon, 08 Jul 2024 21:15:20 +0000
Message-ID: <315959.rc1669333321@nixpkgs.nixlore.dev>
In-Reply-To: <315959.rc1665926486@nixpkgs.nixlore.dev>
References: <315959@nixpkgs.nixlore.dev> <315959.rc1665926486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315959#discussion_r1669333321
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Command-line program for working with ham logfiles.";
> +    homepage = "https://github.com/flwyd/adif-multitool";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mafo ];
> +    mainProgram = "adifmt";
> +  };

`buildGoModule` sets `meta.platforms` to a go-specific default value.
I looked at other go packages and they also use that default value.
