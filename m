From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viddy: 0.4.0 -> 1.0.1
Date: Thu, 22 Aug 2024 12:47:31 +0000
Message-ID: <336100.rc1726991602@nixpkgs.nixlore.dev>
In-Reply-To: <336100.patch.42e323cd7910@nixpkgs.nixlore.dev>
References: <336100@nixpkgs.nixlore.dev> <336100.patch.42e323cd7910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336100#discussion_r1726991602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/viddy/default.nix b/pkgs/tools/misc/viddy/default.nix
> @@ -1,30 +1,39 @@
> [...]
> +  env.VERGEN_BUILD_DATE = "2024-08-22"; # managed via the update script
> +  env.VERGEN_GIT_DESCRIBE = "Nixpkgs";
> +
> +  passthru.updateScript.command = [ ./update.sh ];
>  
>    meta = with lib; {
> -    description = "Modern watch command";
> +    description = "👀 A modern watch command. Time machine and pager etc.";

```suggestion
    description = "Modern watch command, time machine and pager etc.";
```
