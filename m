From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: update document link
Date: Mon, 30 Oct 2023 09:43:13 +0000
Message-ID: <262278.rc1375930017@nixpkgs.nixlore.dev>
In-Reply-To: <262278.patch.92c106c09754@nixpkgs.nixlore.dev>
References: <262278@nixpkgs.nixlore.dev> <262278.patch.92c106c09754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262278#discussion_r1375930017
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -38,7 +38,7 @@ in
>  
>      wrapperConfig = mkOption {
>        type = types.attrs;
> -      default = {};
> +      default = { };

```suggestion
      default = {};
```
I believe we try to avoid drive-by formatting changes in nixpkgs.
