From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenergy: init at 0-unstable-2024-10-10
Date: Thu, 13 Jun 2024 16:53:08 +0000
Message-ID: <297598.rc1638545560@nixpkgs.nixlore.dev>
In-Reply-To: <297598.patch.b78661a7c167@nixpkgs.nixlore.dev>
References: <297598@nixpkgs.nixlore.dev> <297598.patch.b78661a7c167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297598#discussion_r1638545560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zenergy/default.nix b/pkgs/os-specific/linux/zenergy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Based on AMD_ENERGY driver, but with some jiffies added so non-root users can read it safely.";
> +    homepage = "https://github.com/BoukeHaarsma23/zenergy";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ wizardlink ];
> +    platforms = platforms.linux;
> +    outputsToInstall = [ "out" ];

```suggestion
```
That's also the default
