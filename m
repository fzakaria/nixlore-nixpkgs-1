From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.whenever: init at 0.3.4
Date: Tue, 20 Feb 2024 21:19:31 +0000
Message-ID: <290139.rc1496526253@nixpkgs.nixlore.dev>
In-Reply-To: <290139.rc1495498547@nixpkgs.nixlore.dev>
References: <290139@nixpkgs.nixlore.dev> <290139.rc1495498547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290139#discussion_r1496526253
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whenever/default.nix b/pkgs/development/python-modules/whenever/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Strict, predictable, and typed datetimes";
> +    homepage = "https://github.com/ariebovenberg/whenever";
> +    changelog = "https://github.com/ariebovenberg/whenever/blob/${src.rev}/CHANGELOG.rst";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pbsds ];
> +    mainProgram = "whenever";

good catch, this was added by `nix-init`.
