From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loopwm: init at 1.0.0
Date: Sun, 23 Jun 2024 16:55:09 +0000
Message-ID: <321219.rc1650128511@nixpkgs.nixlore.dev>
In-Reply-To: <321219.patch.dbc9dcd31183@nixpkgs.nixlore.dev>
References: <321219@nixpkgs.nixlore.dev> <321219.patch.dbc9dcd31183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321219#discussion_r1650128511
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loopwm/package.nix b/pkgs/by-name/lo/loopwm/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/Applications
> +    cp -r Loop.app $out/Applications
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Not sure to what extend this applies here, yet you might want to have a look at #208242, @matteo-pacini
