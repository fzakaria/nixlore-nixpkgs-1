From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: init at 5.0.9
Date: Mon, 21 Oct 2024 07:23:01 +0000
Message-ID: <340706.rc1808236511@nixpkgs.nixlore.dev>
In-Reply-To: <340706.rc1807918905@nixpkgs.nixlore.dev>
References: <340706@nixpkgs.nixlore.dev> <340706.rc1807918905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340706#discussion_r1808236511
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocis/package.nix b/pkgs/by-name/oc/ocis/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    nodejs
> +    pnpm.configHook
> +  ];
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit pname version src;
> +    sourceRoot = "${src.name}/services/idp";
> +    hash = "sha256-ojrgoyl+xBsgEsx3d3gv5Wf6ziabHoFkEpAoDZcYavo=";

@Scrumplex Done! Thanks for the update.
