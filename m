From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pym3u8downloader: init at 0.1.5
Date: Sat, 17 Aug 2024 22:06:37 +0000
Message-ID: <335463.rc1720840377@nixpkgs.nixlore.dev>
In-Reply-To: <335463.rc1720838783@nixpkgs.nixlore.dev>
References: <335463@nixpkgs.nixlore.dev> <335463.rc1720838783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335463#discussion_r1720840377
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycolorecho/default.nix b/pkgs/development/python-modules/pycolorecho/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pythonImportsCheck = [ "pycolorecho" ];
> +
> +  meta = {
> +    description = "Simple Python package for colorized terminal output";
> +    homepage = "https://github.com/coldsofttech/pycolorecho";
> +    changelog = "https://github.com/coldsofttech/pycolorecho/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

Oops! Thanks for pointing it out!
