From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Thu, 07 Dec 2023 08:30:26 +0000
Message-ID: <267696.rc1418567185@nixpkgs.nixlore.dev>
In-Reply-To: <267696.r1769491301@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev> <267696.r1769491301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#discussion_r1418567185
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenlayer-cli/package.nix b/pkgs/by-name/ei/eigenlayer-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://www.eigenlayer.xyz/";
> +    changelog = "https://github.com/NethermindEth/eigenlayer/releases/tag/${src.rev}";
> +    description = "Utility that manages core operator functionalities like local keys, operator registration and updates";
> +    mainProgram = "eigenlayer-cli";

```suggestion
    mainProgram = "eigenlayer";
```
