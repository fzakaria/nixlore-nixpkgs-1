From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprls: init at 0.2.0
Date: Wed, 03 Jul 2024 00:26:40 +0000
Message-ID: <323392.rc1663325003@nixpkgs.nixlore.dev>
In-Reply-To: <323392.patch.84503818c60c@nixpkgs.nixlore.dev>
References: <323392@nixpkgs.nixlore.dev> <323392.patch.84503818c60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323392#discussion_r1663325003
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprls/package.nix b/pkgs/by-name/hy/hyprls/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  checkFlags = [
> +    # Not yet implemented
> +    "-skip=TestHighLevelParse"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A LSP server for Hyprland's configuration language";
> +    homepage = "https://en.ewen.works/hyprls";

```suggestion
    homepage = "https://en.ewen.works/hyprls";
    changelog = "https://github.com/hyprland-community/hyprls/releases/tag/v${version}";
```
