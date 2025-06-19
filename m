From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] photoprism: 250321-57590c48b -> 250426-27ec7a128
Date: Thu, 19 Jun 2025 21:59:39 +0000
Message-ID: <407100.rc2157701732@nixpkgs.nixlore.dev>
In-Reply-To: <407100.rc2157698955@nixpkgs.nixlore.dev>
References: <407100@nixpkgs.nixlore.dev> <407100.rc2157698955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407100#discussion_r2157701732
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
> @@ -30,18 +40,17 @@ buildGoModule rec {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace internal/commands/passwd.go --replace '/bin/stty' "${coreutils}/bin/stty"
> +    substituteInPlace internal/commands/passwd.go --replace-error '/bin/stty' "${coreutils}/bin/stty"

ah sorry I just applied it. Give me a second
