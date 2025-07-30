From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krename: switch to podofo 0.10, adopt, refactor
Date: Wed, 30 Jul 2025 15:48:56 +0000
Message-ID: <413435.rc2243139966@nixpkgs.nixlore.dev>
In-Reply-To: <413435.rc2242951901@nixpkgs.nixlore.dev>
References: <413435@nixpkgs.nixlore.dev> <413435.rc2242951901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413435#discussion_r2243139966
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krename/package.nix b/pkgs/by-name/kr/krename/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    taglib
> +    exiv2
> +    podofo_0_10
> +  ];
> +
> +  nativeBuildInputs = with libsForQt5; [
> +    extra-cmake-modules
> +    # begin qt libs

I mean, it is literally called libs for qt so i think it's fine.
If you are adamant on changing the name i would be fine with it as long as you can come up with an alternative label.
