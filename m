From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-passbolt-cli: init at 0.3.1
Date: Tue, 07 May 2024 12:04:44 +0000
Message-ID: <304480.rc1592368776@nixpkgs.nixlore.dev>
In-Reply-To: <304480.rc1591162076@nixpkgs.nixlore.dev>
References: <304480@nixpkgs.nixlore.dev> <304480.rc1591162076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304480#discussion_r1592368776
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-passbolt-cli/package.nix b/pkgs/by-name/go/go-passbolt-cli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D $GOPATH/bin/go-passbolt-cli $out/bin/passbolt
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''

Thank you very much! I fixed that now!
