From: "HannahMR" <HannahMR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.12.4-alpha
Date: Thu, 26 Sep 2024 19:02:45 +0000
Message-ID: <302886.rc1777603765@nixpkgs.nixlore.dev>
In-Reply-To: <302886.rc1649217744@nixpkgs.nixlore.dev>
References: <302886@nixpkgs.nixlore.dev> <302886.rc1649217744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302886#discussion_r1777603765
X-GitHub-Login: HannahMR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightning-terminal/default.nix b/pkgs/applications/blockchains/lightning-terminal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "-X" "github.com/lightningnetwork/lnd/build.Commit=lightning-terminal-"
> +    "-X" "github.com/lightningnetwork/lnd/build.CommitHash="
> +    "-X" "github.com/lightningnetwork/lnd/build.GoVersion="
> +    "-X" "github.com/lightningnetwork/lnd/build.RawTags=litd,autopilotrpc,signrpc,walletrpc,chainrpc,invoicesrpc,watchtowerrpc,neutrinorpc,peersrpc"
> +    "-X" "github.com/lightninglabs/lightning-terminal.appFilesPrefix="
> +    "-X" "github.com/lightninglabs/lightning-terminal.Commit="
> +    "-X" "github.com/lightninglabs/loop.Commit=v0.26.6-beta"
> +    "-X" "github.com/lightninglabs/pool.Commit=v0.6.4-beta.0.20231003174306-80d8854a0c4b"

I added actual commit hashes, thanks.
