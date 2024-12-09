From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Mon, 09 Dec 2024 22:26:45 +0000
Message-ID: <341239.rc1876850307@nixpkgs.nixlore.dev>
In-Reply-To: <341239.rc1853663799@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.rc1853663799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1876850307
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  meta = {
> +    description = "Image and texture viewer";
> +    homepage = "https://github.com/bluescan/tacentview";
> +    changelog = "https://github.com/bluescan/tacentview/releases/tag/v${version}";
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ PopeRigby ];
> +    mainProgram = "tacentview";
> +    platforms = lib.platforms.all;

Yeah, I don't see any upstream documentation on Mac, so I'm assuming not.
