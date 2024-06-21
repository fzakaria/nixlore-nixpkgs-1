From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.12.4-alpha
Date: Fri, 21 Jun 2024 16:58:54 +0000
Message-ID: <302886.rc1649217744@nixpkgs.nixlore.dev>
In-Reply-To: <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
References: <302886@nixpkgs.nixlore.dev> <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302886#discussion_r1649217744
X-GitHub-Login: Aleksanaa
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

Where can we get these commit hashes and how can we update it?
