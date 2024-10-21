From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/spiped: init
Date: Mon, 21 Oct 2024 12:01:27 +0000
Message-ID: <350171.rc1808661191@nixpkgs.nixlore.dev>
In-Reply-To: <350171.rc1808313138@nixpkgs.nixlore.dev>
References: <350171@nixpkgs.nixlore.dev> <350171.rc1808313138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350171#discussion_r1808661191
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -928,6 +928,7 @@ in {
>    sourcehut = handleTest ./sourcehut {};
>    spacecookie = handleTest ./spacecookie.nix {};
>    spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark {};
> +  spiped = handleTest ./spiped.nix {};

Done. TIL!
