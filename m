From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprls: init at 0.2.0
Date: Thu, 04 Jul 2024 07:48:43 +0000
Message-ID: <323392.rc1665284794@nixpkgs.nixlore.dev>
In-Reply-To: <323392.patch.84503818c60c@nixpkgs.nixlore.dev>
References: <323392@nixpkgs.nixlore.dev> <323392.patch.84503818c60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323392#discussion_r1665284794
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprls/package.nix b/pkgs/by-name/hy/hyprls/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  vendorHash = "sha256-rG+oGJOABA9ee5nIpC5/U0mMsPhwvVtQvJBlQWfxi5Y=";
> +
> +  checkFlags = [
> +    # Not yet implemented
> +    "-skip=TestHighLevelParse"
> +  ];
> +

```suggestion

  passthru = {
    updateScript = nix-update-script { };
  };

```
should help make this easier to maintain
