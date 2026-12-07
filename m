From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] telegram-desktop: 7.4.4 -> 7.5.3
Date: Mon, 07 Dec 2026 06:30:29 +0000
Message-ID: <595331.rc4821694234@nixpkgs.nixlore.dev>
In-Reply-To: <595331.rc4813878147@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev> <595331.rc4813878147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#discussion_r4821694234
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207063029.WPMa2_bg9DOf4smo-FQFJg44OISWCPMZbEQn59ByW2Q@z>

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
> @@ -92,7 +94,9 @@ stdenv.mkDerivation {
>      apple-sdk_15
>    ];
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = unstableGitUpdater {

(if the commits aren't on master it usually means preston just forgot to push them, not that all new commits will be only on that branch)
