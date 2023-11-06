From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salut: init at unstable-2022-12-17
Date: Mon, 06 Nov 2023 07:18:06 +0000
Message-ID: <265564.rc1382863250@nixpkgs.nixlore.dev>
In-Reply-To: <265564.rc1382554982@nixpkgs.nixlore.dev>
References: <265564@nixpkgs.nixlore.dev> <265564.rc1382554982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265564#discussion_r1382863250
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salut/package.nix b/pkgs/by-name/sa/salut/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [
> +    fontconfig
> +    libxkbcommon
> +    wayland
> +  ];
> +
> +  meta = {
> +    description = "A sleek notification daemon for Wayland";

I suppose it depends on how you read it:
- `pname` is `meta.description`
- `pname` is a/an `meta.description`

Personally I prefer the latter, but I guess it was always intended to be the former: 79d3e0926d68bb760f1a9f28c862c38e6cd8cc45
