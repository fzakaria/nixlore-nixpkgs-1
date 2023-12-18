From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Mon, 18 Dec 2023 21:11:06 +0000
Message-ID: <275224.rc1430649898@nixpkgs.nixlore.dev>
In-Reply-To: <275224.rc1430647285@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev> <275224.rc1430647285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#discussion_r1430649898
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "JSON schema validator for JSON for Modern C++ ";
> +    homepage = "https://github.com/pboettch/json-schema-validator";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ br337 ];
> +    platforms = platforms.all;
> +  };

lib.platforms.all ! I forgot it !
