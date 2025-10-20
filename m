From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Mon, 20 Oct 2025 05:07:11 +0000
Message-ID: <346413.rc2443824005@nixpkgs.nixlore.dev>
In-Reply-To: <346413.patch.cb71b32fe963@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev> <346413.patch.cb71b32fe963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413#discussion_r2443824005
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfclient/default.nix b/pkgs/development/python-modules/cfclient/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    qasync
> +    packaging
> +    qtm
> +    pyqtgraph
> +  ];
> +
> +  buildInputs = [
> +    qt5.qtbase

qt5 will soon be dropped, upstream has already migrated to qt6

Could you update the packages?
