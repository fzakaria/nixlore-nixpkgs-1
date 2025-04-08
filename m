From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] layan-cursors: init at 2021-08-01
Date: Tue, 08 Apr 2025 10:12:39 +0000
Message-ID: <383559.rc2032863966@nixpkgs.nixlore.dev>
In-Reply-To: <383559.rc2030508038@nixpkgs.nixlore.dev>
References: <383559@nixpkgs.nixlore.dev> <383559.rc2030508038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383559#discussion_r2032863966
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/layan-cursors/package.nix b/pkgs/by-name/la/layan-cursors/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "layan-cursors";
> +  version = "2021-08-01";
> +
> +  src = fetchFromGitHub {
> +    owner = "vinceliuice";
> +    repo = "Layan-cursors";
> +    tag = "${finalAttrs.version}";

Got it. Fixed it
