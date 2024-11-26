From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: init at 1.0.0
Date: Tue, 26 Nov 2024 12:40:35 +0000
Message-ID: <302781.rc1858469986@nixpkgs.nixlore.dev>
In-Reply-To: <302781.patch.48aee7ab24b5@nixpkgs.nixlore.dev>
References: <302781@nixpkgs.nixlore.dev> <302781.patch.48aee7ab24b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302781#discussion_r1858469986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Nextcloud Talk Desktop Client Preview";
> +    homepage = "https://github.com/nextcloud/talk-desktop";
> +    changelog = "https://github.com/nextcloud/talk-desktop/blob/${finalAttrs.version}/CHANGELOG.md";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ kashw2 ];
> +    mainProgram = finalAttrs.pname;

```suggestion
    mainProgram = "nextcloud-talk-desktop";
```
the entire point of introducing mainProgram was to no longer do that
