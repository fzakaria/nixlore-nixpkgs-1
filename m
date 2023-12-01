From: "zedseven" <zedseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] endlines: init at 1.9.2
Date: Fri, 01 Dec 2023 04:34:07 +0000
Message-ID: <271173.rc1411589944@nixpkgs.nixlore.dev>
In-Reply-To: <271173.rc1411200326@nixpkgs.nixlore.dev>
References: <271173@nixpkgs.nixlore.dev> <271173.rc1411200326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271173#discussion_r1411589944
X-GitHub-Login: zedseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endlines/package.nix b/pkgs/by-name/en/endlines/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/mdolidon/endlines";
> +      description = "Easy conversion between new-line conventions";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [zedseven];
> +      mainProgram = "endlines";
> +      platforms = platforms.unix;

Thank you for your review! I've applied your suggestions, and added that website to my growing list of docs to reference.
