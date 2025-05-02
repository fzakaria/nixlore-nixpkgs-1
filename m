From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Iotools: fix werror + add psb_status package
Date: Fri, 02 May 2025 19:12:03 +0000
Message-ID: <401975.rc2072042276@nixpkgs.nixlore.dev>
In-Reply-To: <401975.patch.1aa767cd3571@nixpkgs.nixlore.dev>
References: <401975@nixpkgs.nixlore.dev> <401975.patch.1aa767cd3571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401975#discussion_r2072042276
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psb_status/package.nix b/pkgs/by-name/ps/psb_status/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ iotools ]}
> +  '';
> +
> +  meta = {
> +    description = "A script to check Platform Secure Boot enablement on Zen based AMD CPUs";
> +    homepage = "https://github.com/mkopec/psb_status";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Are you willing to maintain the package? It would be nice to avoid adding one more orphaned package :sweat_smile:
