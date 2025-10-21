From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 19:00:45 +0000
Message-ID: <404233.rc2449406614@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2449162472@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2449162472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2449406614
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -145,4 +148,186 @@ rec {
> [...]
> +    ]
> +    ```
> +
> +    :::
> +  */
> +  toCommandLineGNU =
> +    {
> +      isLong ? optionName: lib.stringLength optionName > 1,

I prefer `> 1` for clarity.
