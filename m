From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ternimal: init at 0.1.0-unstable-2017-12-31
Date: Thu, 04 Apr 2024 01:52:35 +0000
Message-ID: <301145.rc1550761481@nixpkgs.nixlore.dev>
In-Reply-To: <301145.rc1550758321@nixpkgs.nixlore.dev>
References: <301145@nixpkgs.nixlore.dev> <301145.rc1550758321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301145#discussion_r1550761481
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/ternimal/package.nix b/pkgs/by-name/te/ternimal/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    cp ternimal $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

No worries. It happens.
