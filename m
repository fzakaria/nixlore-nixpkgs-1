From: "br337" <br337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Mon, 25 Dec 2023 13:27:57 +0000
Message-ID: <275224.rc1436090927@nixpkgs.nixlore.dev>
In-Reply-To: <275224.rc1435165611@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev> <275224.rc1435165611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#discussion_r1436090927
X-GitHub-Login: br337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = {
> +    description = "JSON schema validator for JSON for Modern C++";
> +    homepage = "https://github.com/pboettch/json-schema-validator";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ br337 ];
> +    platforms = lib.platforms.all;
> +  };

So should I implement this change now or should I resolve the issue without further changes?
