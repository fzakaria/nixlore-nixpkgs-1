From: "albertilagan" <albertilagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heimdall-proxy: 0.15.7 -> 0.15.8
Date: Mon, 03 Mar 2025 14:56:59 +0000
Message-ID: <386724.rc1977664075@nixpkgs.nixlore.dev>
In-Reply-To: <386724.rc1977607457@nixpkgs.nixlore.dev>
References: <386724@nixpkgs.nixlore.dev> <386724.rc1977607457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386724#discussion_r1977664075
X-GitHub-Login: albertilagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
> @@ -38,6 +38,6 @@ buildGo124Module {
>      homepage = "https://dadrus.github.io/heimdall";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ albertilagan ];
> -    mainProgram = "heimdall-proxy";
> +    mainProgram = "heimdall";

alright, then I guess this change is correct. got the `mainProgram` on my init. 
```
nixpkgs  heimdall-0.15.8
→ nix-build -A heimdall-proxy
/nix/store/wg6x501vmjvrqgynpb2fl74ci8ivc9sz-heimdall-proxy-0.15.8

nixpkgs  heimdall-0.15.8
→ ls /nix/store/wg6x501vmjvrqgynpb2fl74ci8ivc9sz-heimdall-proxy-0.15.8/bin
 heimdall
```
