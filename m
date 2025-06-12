From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fan2go: 0.9.0 -> 0.10.0
Date: Thu, 12 Jun 2025 13:58:01 +0000
Message-ID: <405283.rc2142835399@nixpkgs.nixlore.dev>
In-Reply-To: <405283.rc2142666918@nixpkgs.nixlore.dev>
References: <405283@nixpkgs.nixlore.dev> <405283.rc2142666918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405283#discussion_r2142835399
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fan2go/package.nix b/pkgs/by-name/fa/fan2go/package.nix
> @@ -30,6 +32,26 @@ buildGo123Module rec {
>      rm internal/fans/cmd_test.go
>    '';
>  
> +  GIT_REV = "3982d52";

Should be fixed by c88e955e02353faf082aae2d7b235e93aabe9836.
