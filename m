From: "nipeharefa" <nipeharefa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidekick: init at 0.6.6
Date: Mon, 04 Nov 2024 10:39:51 +0000
Message-ID: <353505.rc1827525084@nixpkgs.nixlore.dev>
In-Reply-To: <353505.rc1827501337@nixpkgs.nixlore.dev>
References: <353505@nixpkgs.nixlore.dev> <353505.rc1827501337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353505#discussion_r1827525084
X-GitHub-Login: nipeharefa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sidekick/package.nix b/pkgs/by-name/si/sidekick/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Bare metal to production ready in mins; your own fly server on your VPS.";

updated @Kek5chen, could you please check again
