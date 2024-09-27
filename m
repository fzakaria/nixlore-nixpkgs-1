From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dethrace: init at 0.8.0
Date: Fri, 27 Sep 2024 13:55:19 +0000
Message-ID: <344878.rc1778672024@nixpkgs.nixlore.dev>
In-Reply-To: <344878.patch.905e2db07810@nixpkgs.nixlore.dev>
References: <344878@nixpkgs.nixlore.dev> <344878.patch.905e2db07810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344878#discussion_r1778672024
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dethrace/package.nix b/pkgs/by-name/de/dethrace/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [ cmake perl ];
> +
> +  installPhase = ''
> +    install -Dm755 dethrace $out/bin/dethrace
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://twitter.com/dethrace_labs";

`mainProgram`?
