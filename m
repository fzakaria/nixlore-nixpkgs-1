From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.8.2 -> 4.9.5
Date: Mon, 31 Mar 2025 20:33:19 +0000
Message-ID: <384058.rc2021728632@nixpkgs.nixlore.dev>
In-Reply-To: <384058.patch.15ffdcd46fb0@nixpkgs.nixlore.dev>
References: <384058@nixpkgs.nixlore.dev> <384058.patch.15ffdcd46fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384058#discussion_r2021728632
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -37,12 +38,16 @@ buildPythonApplication rec {
> [...]
> -    # Adds AppIndicator3 namespace
> -    libappindicator-gtk3
> -    # Adds AyatanaAppIndicator3 namespace
> -    libayatana-appindicator
> -  ];
> +  buildInputs =
> +    [
> +      libnotify # gir

Maybe I'm missing something, but what do you mean by the gir comment?
