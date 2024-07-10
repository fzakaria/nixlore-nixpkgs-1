From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Wed, 10 Jul 2024 07:47:56 +0000
Message-ID: <325824.rc1671792021@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1671716667@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1671716667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1671792021
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Web client for Ente Photos";
> +    homepage = "https://ente.io/";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ surfaceflinger pinpox ];
> +    mainProgram = "web";

> I had a quick look at `npmHooks.npmInstallHook` but didn't get it to work, let me know if you do. The directory structure as it currently is allows hosting the package using something like nginx (see [wiki.nixos.org/wiki/Ente_Photos](https://wiki.nixos.org/wiki/Ente_Photos) for an example).

So this package doesn't generate an executable? Or does nginx uses this executable? And other html/js files? I think I read somewhere you mentioned you have a module sort of working for this, perhaps it'd be better to add it to this PR.
