From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Tue, 14 Jan 2025 17:10:09 +0000
Message-ID: <373562.rc1915274567@nixpkgs.nixlore.dev>
In-Reply-To: <373562.patch.7bd40e30edc2@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.patch.7bd40e30edc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1915274567
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
> @@ -1,78 +1,109 @@
> [...]
> +
> +  passthru = {
> +    bundle = callPackage ./bundle.nix { };
> +    updateScript = nix-update-script { };
> +  };
> 
>    meta = {
> +    description = "Scaffolding CLI for Astal+TypeScript";

As per https://github.com/NixOS/nixpkgs/pull/373562/files#r1914975896

Something like "Typescript frontend of Widget system powered by Astal" 

You can put more details/explain in longDescription
