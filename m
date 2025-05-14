From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capacities: init at 1.48.7
Date: Wed, 14 May 2025 11:06:26 +0000
Message-ID: <360002.rc2088682521@nixpkgs.nixlore.dev>
In-Reply-To: <360002.patch.fb45fb279970@nixpkgs.nixlore.dev>
References: <360002@nixpkgs.nixlore.dev> <360002.patch.fb45fb279970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360002#discussion_r2088682521
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +}:
> +let
> +  pname = "capacities";
> +  version = "1.43.34";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://capacities-desktop-app.fra1.cdn.digitaloceanspaces.com/Capacities-1.43.34.AppImage";

I think this url is problematic, because it seems that the entry for this version have been removed from the S3. This could happen again in the future when future release will be made, so i think we need a backup plan for this
