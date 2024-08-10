From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitrise: init at 2.19.0
Date: Sat, 10 Aug 2024 09:41:50 +0000
Message-ID: <332816.rc1712613927@nixpkgs.nixlore.dev>
In-Reply-To: <332816.patch.5a558cc13f11@nixpkgs.nixlore.dev>
References: <332816@nixpkgs.nixlore.dev> <332816.patch.5a558cc13f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332816#discussion_r1712613927
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-X github.com/bitrise-io/bitrise/version.Commit=${src.rev}"
> +    "-X github.com/bitrise-io/bitrise/version.BuildNumber=0"
> +  ];
> +  CGO_ENABLED = 0;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
