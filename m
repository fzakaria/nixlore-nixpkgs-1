From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Thu, 21 Dec 2023 11:13:48 +0000
Message-ID: <275224.rc1433931850@nixpkgs.nixlore.dev>
In-Reply-To: <275224.patch.f6b24b3b68df@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev> <275224.patch.f6b24b3b68df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#discussion_r1433931850
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-Ybr5dNmjBBPTYPvgorJ6t2+zvAjxYQISWXJmgUVHBVE=";
> +  };
> +
> +  buildInputs = [ nlohmann_json ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    description = "JSON schema validator for JSON for Modern C++ ";

```suggestion
    description = "JSON schema validator for JSON for Modern C++";
```
