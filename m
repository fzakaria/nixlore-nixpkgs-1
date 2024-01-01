From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixseparatedebuginfod: init at 0.3.0, plus module and nixos test
Date: Mon, 01 Jan 2024 12:42:53 +0000
Message-ID: <271030.rc1439021285@nixpkgs.nixlore.dev>
In-Reply-To: <271030.rc1438976565@nixpkgs.nixlore.dev>
References: <271030@nixpkgs.nixlore.dev> <271030.rc1438976565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271030#discussion_r1439021285
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixseparatedebuginfod/package.nix b/pkgs/by-name/ni/nixseparatedebuginfod/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    license = licenses.gpl3Only;
> +    maintainers = [ maintainers.symphorien ];
> +    platforms = platforms.linux;
> +    mainProgram = "nixseparatedebuginfod";
> +  };
> +
> +  passthru = {
> +    tests = {

moved
