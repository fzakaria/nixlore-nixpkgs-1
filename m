From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Wed, 09 Apr 2025 16:35:29 +0000
Message-ID: <396769.rc2035743392@nixpkgs.nixlore.dev>
In-Reply-To: <396769.patch.5ae916e2045d@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev> <396769.patch.5ae916e2045d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#discussion_r2035743392
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "bevy_skein";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "rust-adventure";
> +    repo = "skein";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-HdSG2ch2qJ3Ve6tGFOUa4UKo91SRmtf1AIQBIXfVc0w=";

this hash is wrong, please build the package before pushing changes
