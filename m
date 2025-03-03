From: "albertilagan" <albertilagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heimdall-proxy: 0.15.7 -> 0.15.8
Date: Mon, 03 Mar 2025 15:04:27 +0000
Message-ID: <386724.rc1977676095@nixpkgs.nixlore.dev>
In-Reply-To: <386724.rc1977607457@nixpkgs.nixlore.dev>
References: <386724@nixpkgs.nixlore.dev> <386724.rc1977607457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386724#discussion_r1977676095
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

the binary is `heimdall` though? and also I'm getting this with the one deployed in nixpkgs (v0.15.5) (which uses `heimdall-proxy` as `mainProgram`)

![CleanShot 2025-03-03 at 23 01 59@2x](https://github.com/user-attachments/assets/ad86a83a-ce68-493a-add1-525a46942523)
![CleanShot 2025-03-03 at 23 03 57@2x](https://github.com/user-attachments/assets/eacab09c-da80-493c-bcd3-2c5382aa8902)
