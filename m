From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capacities: init at 1.48.7
Date: Mon, 19 May 2025 01:35:57 +0000
Message-ID: <360002.rc2094710998@nixpkgs.nixlore.dev>
In-Reply-To: <360002.rc2088682521@nixpkgs.nixlore.dev>
References: <360002@nixpkgs.nixlore.dev> <360002.rc2088682521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360002#discussion_r2094710998
X-GitHub-Login: redyf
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

I managed to save the newest page in there after a few tries :smile:
