From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: init at 2.1.0
Date: Thu, 04 Apr 2024 02:12:56 +0000
Message-ID: <296350.rc1550773411@nixpkgs.nixlore.dev>
In-Reply-To: <296350.rc1550344902@nixpkgs.nixlore.dev>
References: <296350@nixpkgs.nixlore.dev> <296350.rc1550344902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296350#discussion_r1550773411
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  inherit version src;
> +
> +  pname = "komac";
> +
> +  cargoHash = "sha256-J4QZzbyDr4SDt6LlAy9ZdpqgIufZCZHmOC9eu70wMsM=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk_11_0.frameworks.SystemConfiguration

`apple_sdk` worked on my Intel MacBook 👍
