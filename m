From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] onionbalance: init at 0.2.3
Date: Wed, 05 Feb 2025 02:54:28 +0000
Message-ID: <379439.rc1942178355@nixpkgs.nixlore.dev>
In-Reply-To: <379439.patch.b055eda10e92@nixpkgs.nixlore.dev>
References: <379439@nixpkgs.nixlore.dev> <379439.patch.b055eda10e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379439#discussion_r1942178355
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    ))
> +  ];
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ MulliganSecurity ];
> +    mainProgram = "onionbalance-config";
> +    license = lib.licenses.mit;
> +    homepage = "https://gitlab.torproject.org/tpo/onion-services/onionbalance";

add changelog
