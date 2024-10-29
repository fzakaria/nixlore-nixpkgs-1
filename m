From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rain-bittorrent: init at 1.12.17
Date: Tue, 29 Oct 2024 07:06:04 +0000
Message-ID: <335455.rc1820199257@nixpkgs.nixlore.dev>
In-Reply-To: <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
References: <335455@nixpkgs.nixlore.dev> <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335455#discussion_r1820199257
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "BitTorrent client and library in Go";
> +    homepage = "https://github.com/cenkalti/rain";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ justinrubek ];
> +    mainProgram = "rain";
> +  };

```suggestion
  meta = {
    description = "BitTorrent client and library in Go";
    homepage = "https://github.com/cenkalti/rain";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ justinrubek ];
    mainProgram = "rain";
  };
```
