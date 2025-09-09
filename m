From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.mkEUI64Suffix: init
Date: Tue, 09 Sep 2025 07:14:36 +0000
Message-ID: <416086.rc2332263796@nixpkgs.nixlore.dev>
In-Reply-To: <416086.rc2316586218@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev> <416086.rc2316586218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086#discussion_r2332263796
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -45,5 +45,39 @@ in
> [...]
> +      ```
> +
> +      # Argumemts
> +
> +      mac
> +      : The MAC address (may contain these delimiters: `:`, `-` or `.` but it's not necessary)
> +    */
> +    mkEUI64Suffix =

@misuzu added some tests in network.sh and rewrited function a bit
