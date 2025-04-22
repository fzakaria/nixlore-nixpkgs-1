From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] greetd.qtgreet: init at 2.0.3.95
Date: Tue, 22 Apr 2025 01:58:39 +0000
Message-ID: <400619.rc2053197195@nixpkgs.nixlore.dev>
In-Reply-To: <400619.rc2053194184@nixpkgs.nixlore.dev>
References: <400619@nixpkgs.nixlore.dev> <400619.rc2053194184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400619#discussion_r2053197195
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayqt/default.nix b/pkgs/development/libraries/wayqt/default.nix
> @@ -5,48 +5,41 @@
> [...]
>      pkg-config
> -    qttools
>      ninja
>    ];
>  
>    buildInputs = [
> -    qtbase
> -    qtwayland

Reverted.
