From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: init at 0.20.0
Date: Wed, 02 Oct 2024 10:31:10 +0000
Message-ID: <345905.rc1784276705@nixpkgs.nixlore.dev>
In-Reply-To: <345905.patch.5eb022fdb22e@nixpkgs.nixlore.dev>
References: <345905@nixpkgs.nixlore.dev> <345905.patch.5eb022fdb22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345905#discussion_r1784276705
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      --replace-fail '"beforeBuildCommand": "npm run build"' '"beforeBuildCommand": ""'
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/gulbanana/gg";
> +    changelog = "https://github.com/gulbanana/gg/releases/tag/v${version}";
> +    description = "GUI for jj users";
> +    platform = lib.platforms.unix;

rust doesn't support all `lib.platforms.unix`
