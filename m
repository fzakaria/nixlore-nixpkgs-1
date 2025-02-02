From: "rskew" <rskew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Sun, 02 Feb 2025 04:41:09 +0000
Message-ID: <378389.rc1938399007@nixpkgs.nixlore.dev>
In-Reply-To: <378389.rc1938275975@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.rc1938275975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r1938399007
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  pythonImportsCheck = [ "logica" ];
> +
> +  meta = with lib; {
> +    description = "Logica is an open source declarative logic programming language for data manipulation.";
> +    homepage = "https://logica.dev/";
> +    license = with licenses; [ asl20 ];
> +  };

Done
