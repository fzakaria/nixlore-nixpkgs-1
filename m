From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wfview: init at 2.10, {libsForQt5,kdePackages}.qcustomplot: init at 2.1.1
Date: Mon, 12 May 2025 13:48:18 +0000
Message-ID: <404699.rc2084720549@nixpkgs.nixlore.dev>
In-Reply-To: <404699.rc2083636236@nixpkgs.nixlore.dev>
References: <404699@nixpkgs.nixlore.dev> <404699.rc2083636236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404699#discussion_r2084720549
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qcustomplot/default.nix b/pkgs/development/libraries/qcustomplot/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  buildInputs = [ qtbase ];
> +
> +  nativeBuildInputs = [
> +    qmake
> +  ];

> Applying the above should fix the issue. I can also push these changes onto your branch if you prefer (although I'm apparently not allowed to at the moment).

I'm testing these changes by GitHub CI in my own NUR repo, I'll push it later if it all passes.

Thanks for your help ^_^
