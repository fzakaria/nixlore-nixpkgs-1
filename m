From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luminous-ttv: init at 0.5.7
Date: Sun, 18 Aug 2024 03:19:16 +0000
Message-ID: <335481.rc1720884517@nixpkgs.nixlore.dev>
In-Reply-To: <335481.rc1720854040@nixpkgs.nixlore.dev>
References: <335481@nixpkgs.nixlore.dev> <335481.rc1720854040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335481#discussion_r1720884517
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luminous-ttv/package.nix b/pkgs/by-name/lu/luminous-ttv/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoHash = "sha256-jbtHxarRQ8gpCBc/HZWSnkzMrlMMltpknUBV1SGVq/I=";
> +
> +  meta = {
> +    description = "A Rust server to retrieve and relay a playlist for Twitch livestreams/VODs.";
> +    homepage = "https://github.com/AlyoshaVasilieva/{pname}";
> +    downloadPage = "https://github.com/AlyoshaVasilieva/{pname}/releases/latest";
> +    changelog = "https://github.com/AlyoshaVasilieva/{pname}/releases/tag/v{version}";

Better: do not use "${pname}"

https://github.com/NixOS/nixpkgs/pull/278611
