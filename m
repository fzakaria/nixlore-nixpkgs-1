From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logdy: fix hash
Date: Sun, 08 Jun 2025 18:54:01 +0000
Message-ID: <414924.rc2134798225@nixpkgs.nixlore.dev>
In-Reply-To: <414924.rc2134580182@nixpkgs.nixlore.dev>
References: <414924@nixpkgs.nixlore.dev> <414924.rc2134580182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414924#discussion_r2134798225
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logdy/package.nix b/pkgs/by-name/lo/logdy/package.nix
> @@ -43,6 +43,7 @@ buildGoModule rec {
>        skippedTests = [
>          "TestClientLoad" # index out of range
>          "TestLogdyE2E_(No|Stdin)Command" # hang forever
> +        "TestLogdyE2E_Socket"

Yesterday i had a timeout on it, well cant reproduce it
