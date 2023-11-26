From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Sun, 26 Nov 2023 23:47:26 +0000
Message-ID: <267696.rc1405511429@nixpkgs.nixlore.dev>
In-Reply-To: <267696.rc1400571958@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev> <267696.rc1400571958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#discussion_r1405511429
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenlayer-cli/package.nix b/pkgs/by-name/ei/eigenlayer-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/eigenlayer $out/bin/eigenlayer-cli
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.eigenlayer.xyz/";
> +    changelog = "https://github.com/NethermindEth/eigenlayer/releases/tag/v${version}";

Good point, done
