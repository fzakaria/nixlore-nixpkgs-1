From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Mon, 30 Dec 2024 13:42:29 +0000
Message-ID: <367176.rc1899553111@nixpkgs.nixlore.dev>
In-Reply-To: <367176.rc1899177076@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.rc1899177076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1899553111
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "bmputil";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "blackmagic-debug";
> +    repo = "bmputil";
> +    rev = "v${version}";

You need to rebase your branch on master. The tag argument is a fairly recent addition.
