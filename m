From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.1.5
Date: Wed, 30 Apr 2025 17:26:32 +0000
Message-ID: <403103.rc2069152444@nixpkgs.nixlore.dev>
In-Reply-To: <403103.patch.371abaf4dc89@nixpkgs.nixlore.dev>
References: <403103@nixpkgs.nixlore.dev> <403103.patch.371abaf4dc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403103#discussion_r2069152444
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcat/package.nix b/pkgs/by-name/mc/mcat/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cat command for documents / images / videos and more";
> +    homepage = "https://github.com/Skardyy/mcat";
> +    changelog = "https://github.com/Skardyy/mcat/releases/tag/v${finalAttrs.version}";

the release page doesn't seem to contain the actual changelog...
```suggestion
    changelog = "https://github.com/Skardyy/mcat/blob/v${finalAttrs.version}/CHANNELOG.md";
```
and don't forget to fix the typo when updating to the next version
