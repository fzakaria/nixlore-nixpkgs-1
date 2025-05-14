From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wfview: init at 2.10, {libsForQt5,kdePackages}.qcustomplot: init at 2.1.1
Date: Wed, 14 May 2025 13:21:56 +0000
Message-ID: <404699.rc2088931718@nixpkgs.nixlore.dev>
In-Reply-To: <404699.rc2088866054@nixpkgs.nixlore.dev>
References: <404699@nixpkgs.nixlore.dev> <404699.rc2088866054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404699#discussion_r2088931718
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wfview/package.nix b/pkgs/by-name/wf/wfview/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Open-source software for the control of modern Icom radios";
> +    homepage = "https://wfview.org/";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ Cryolitia ];

The main program's name is the same wfview, could we omitted it in this case?
