From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Fri, 05 Apr 2024 23:46:53 +0000
Message-ID: <287908.rc1554436168@nixpkgs.nixlore.dev>
In-Reply-To: <287908.rc1554435299@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.rc1554435299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1554436168
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    longDescription = ''
> +      SillyTavern is a user interface you can install on your computer (and Android phones) that allows you to interact with
> +      text generation AIs and chat/roleplay with characters you or the community create.
> +    '';
> +    downloadPage = "https://github.com/SillyTavern/SillyTavern/releases";
> +    homepage = "https://docs.sillytavern.app/";
> +    mainProgram = "sillytavern";
> +    license = licenses.agpl3;

This one's more of a nitpick than anything, but I had to change it when rebasing on top of my nixpkgs checkout (in case there are any heavy dependencies to build)
