From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jamulus: 3.10.0 -> 3.11.0
Date: Wed, 11 Dec 2024 01:52:41 +0000
Message-ID: <362464.rc1879201444@nixpkgs.nixlore.dev>
In-Reply-To: <362464.patch.cdfe22455a0e@nixpkgs.nixlore.dev>
References: <362464@nixpkgs.nixlore.dev> <362464.patch.cdfe22455a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362464#discussion_r1879201444
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -3,34 +3,30 @@
> [...]
>    fetchFromGitHub,
>    pkg-config,
> -  qtscript,
> -  qmake,
> -  qtbase,
> -  qtmultimedia,
> -  qtdeclarative,
> +  libsForQt5,

Could you split the refactor and update commits?
