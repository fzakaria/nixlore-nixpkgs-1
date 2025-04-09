From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krillinai: init at 1.1.0
Date: Wed, 09 Apr 2025 21:34:36 +0000
Message-ID: <397203.rc2036173637@nixpkgs.nixlore.dev>
In-Reply-To: <397203.patch.4efdaed72781@nixpkgs.nixlore.dev>
References: <397203@nixpkgs.nixlore.dev> <397203.patch.4efdaed72781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397203#discussion_r2036173637
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krillinai/package.nix b/pkgs/by-name/kr/krillinai/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Video translation and dubbing tool";
> +    homepage = "https://github.com/krillinai/KrillinAI";
> +    changelog = "https://github.com/krillinai/KrillinAI/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/krillinai/KrillinAI/releases/tag/v${finalAttrs.version}";
```
#367739
