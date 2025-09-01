From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 01 Sep 2025 14:08:47 +0000
Message-ID: <348655.rc2314068326@nixpkgs.nixlore.dev>
In-Reply-To: <348655.patch.b39f8cb0a110@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.patch.b39f8cb0a110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2314068326
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      which
> +    ]}"
> +  ];
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "Configuring and streaming custom live channels using your media library";

[nitpick] The description should start with a verb or article for consistency with other package descriptions. Consider: 'Tool for configuring and streaming custom live channels using your media library' or 'A tool for configuring and streaming custom live channels using your media library'.
```suggestion
    description = "A tool for configuring and streaming custom live channels using your media library";
```
