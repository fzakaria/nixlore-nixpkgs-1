From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usacloud: init at 1.14.1
Date: Fri, 14 Feb 2025 23:32:28 +0000
Message-ID: <382054.rc1956862003@nixpkgs.nixlore.dev>
In-Reply-To: <382054.rc1956797363@nixpkgs.nixlore.dev>
References: <382054@nixpkgs.nixlore.dev> <382054.rc1956797363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382054#discussion_r1956862003
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usacloud/package.nix b/pkgs/by-name/us/usacloud/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  meta = {
> +    description = "CLI client for the Sakura Cloud";
> +    homepage = "https://github.com/sacloud/usacloud";

It seems there is no `CHANGELOG.md`, so I added `https://github.com/sacloud/usacloud/releases/tag/v${version}` instead.
Thank you!
