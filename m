From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Sat, 23 Dec 2023 13:28:53 +0000
Message-ID: <275224.rc1435603547@nixpkgs.nixlore.dev>
In-Reply-To: <275224.rc1435165611@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev> <275224.rc1435165611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#discussion_r1435603547
X-GitHub-Login: pbsds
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

Being able to disable the `bin/${pname}` fallback behavior of `lib.getExe` with something like `mainProgram = null` would be great, but implementing that that is outside the scope of this PR
