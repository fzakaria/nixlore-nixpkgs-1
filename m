From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lix_2_92: init at 2.92.0
Date: Sun, 19 Jan 2025 12:33:22 +0000
Message-ID: <375030.rc1921543777@nixpkgs.nixlore.dev>
In-Reply-To: <375030.patch.0d7c275edced@nixpkgs.nixlore.dev>
References: <375030@nixpkgs.nixlore.dev> <375030.patch.0d7c275edced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030#discussion_r1921543777
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -69,6 +73,20 @@ lib.makeExtensible (self: {
> [...]
> -  stable = self.lix_2_91;
> +  lix_2_92 = (
> +    common {
> +      version = "2.92.0";
> +      hash = "sha256-vm5Ddu2PFeu/zACE+M/xyT04sfZ4FApvyiUgrZ0BA84=";
> +      docCargoHash = "sha256-waA1VX/xW9Yj+EBcu6bnAXgJN2pNkPfnIuV+cwxozc8=";
> +      cargoHash = "sha256-YMyNOXdlx0I30SkcmdW/6DU0BYc3ZOa2FMJSKMkr7I8=";
> +      postFetch = ''

not required anymore
