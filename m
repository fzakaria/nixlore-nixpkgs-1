From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscavmgr: init at 0.4.1
Date: Sat, 07 Sep 2024 00:25:35 +0000
Message-ID: <339627.rc1747835428@nixpkgs.nixlore.dev>
In-Reply-To: <339627.patch.15b6601c33ed@nixpkgs.nixlore.dev>
References: <339627@nixpkgs.nixlore.dev> <339627.patch.15b6601c33ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339627#discussion_r1747835428
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscavmgr/package.nix b/pkgs/by-name/os/oscavmgr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = {
> +    description = "Face tracking & utilities for Resonite and VRChat";
> +    homepage = "https://github.com/galister/oscavmgr";
> +    changelog = "https://github.com/galister/oscavmgr/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Scrumplex ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.unix;
```
Can I confirm that this is linux-only and not generally unix-compatible (e.g. the BSDs)?
