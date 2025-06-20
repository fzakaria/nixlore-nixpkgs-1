From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Fri, 20 Jun 2025 11:50:31 +0000
Message-ID: <374302.rc2158778250@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2091867594@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2091867594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2158778250
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    ++ lib.optional enableMate mate.mate-panel-with-applets
> +    ++ lib.optionals enableJayatana [
> +      jdk
> +      stripJavaArchivesHook
> +    ];
> +
> +  buildInputs =
> +    [

So what should I do?
