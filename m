From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Wed, 15 Nov 2023 17:20:55 +0000
Message-ID: <267696.rc1394520683@nixpkgs.nixlore.dev>
In-Reply-To: <267696@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#discussion_r1394520683
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenlayer-cli/package.nix b/pkgs/by-name/ei/eigenlayer-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.eigenlayer.xyz/";
> +    changelog = "https://github.com/NethermindEth/eigenlayer/releases/tag/v${version}";
> +    description = "Utility manages core operator functionalities like local key management, operator registration and updates";
> +    mainProgram = "eigenlayer-cli";
> +    license = licenses.bsl11;
> +    maintainers = with maintainers; [selfuryon];

```suggestion
    maintainers = with maintainers; [ selfuryon ];
```
