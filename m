From: "TrueBad0ur" <TrueBad0ur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] rogauracore: init at 1.6.0
Date: Thu, 04 Jan 2024 19:38:58 +0000
Message-ID: <278570.rc1442176557@nixpkgs.nixlore.dev>
In-Reply-To: <278570.rc1441821352@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev> <278570.rc1441821352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570#discussion_r1442176557
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rogauracore/package.nix b/pkgs/by-name/ro/rogauracore/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Linux-compatible open-source libusb implementation similar to the ROG Aura Core software";
> +    homepage = "https://github.com/wroberts/rogauracore";
> +    maintainers = [ "truebad0ur" ];

Yeah, of course, sorry for stupid things, first steps in contributing. Took examples from from official mans and comments on nix forum. And all of them are different
