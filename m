From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequin: init at 0.2.0
Date: Fri, 22 Nov 2024 21:53:26 +0000
Message-ID: <358034.rc1854770470@nixpkgs.nixlore.dev>
In-Reply-To: <358034.patch.cac396db249b@nixpkgs.nixlore.dev>
References: <358034@nixpkgs.nixlore.dev> <358034.patch.cac396db249b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358034#discussion_r1854770470
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequin/package.nix b/pkgs/by-name/se/sequin/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec {
> +  pname = "sequin";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "charmbracelet";
> +    repo = "sequin";
> +    rev = "v${version}";

`refs/tags/v${version}` is safer
