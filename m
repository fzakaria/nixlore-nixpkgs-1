From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serigy: init at 1.1
Date: Thu, 22 May 2025 13:57:20 +0000
Message-ID: <409654.rc2102638906@nixpkgs.nixlore.dev>
In-Reply-To: <409654.patch.6db423908fd4@nixpkgs.nixlore.dev>
References: <409654@nixpkgs.nixlore.dev> <409654.patch.6db423908fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409654#discussion_r2102638906
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serigy/package.nix b/pkgs/by-name/se/serigy/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/CleoMenezesJr/Serigy";
> +    description = "Pin your clipboard";

```suggestion
    description = "Store important information from your clipboard selectively and securely";
```

This would better describe the functionality
