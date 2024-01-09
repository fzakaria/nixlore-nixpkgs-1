From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-cli: 0.41.0 -> 2.0.6
Date: Tue, 09 Jan 2024 21:11:12 +0000
Message-ID: <279832.rc1446616995@nixpkgs.nixlore.dev>
In-Reply-To: <279832.patch.e9a0f9b484bd@nixpkgs.nixlore.dev>
References: <279832@nixpkgs.nixlore.dev> <279832.patch.e9a0f9b484bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279832#discussion_r1446616995
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/immich-cli/default.nix b/pkgs/tools/misc/immich-cli/default.nix
> @@ -1,27 +1,29 @@
> [...]
> +
> +  postPatch = ''
> +    cd cli
> +  '';
>  
>    meta = {
> -    changelog = "https://github.com/immich-app/CLI/releases/tag/${src.rev}";
> +    changelog = "https://github.com/immich-app/immich/releases/tag/v${immich_version}";

```suggestion
    changelog = "https://github.com/immich-app/immich/releases/tag/${src.rev}";
```
