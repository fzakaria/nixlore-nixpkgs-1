From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-meta-json-schema: init at 7.0.3
Date: Thu, 13 Mar 2025 21:08:11 +0000
Message-ID: <389197.rc1994305914@nixpkgs.nixlore.dev>
In-Reply-To: <389197.patch.b15d72589b67@nixpkgs.nixlore.dev>
References: <389197@nixpkgs.nixlore.dev> <389197.patch.b15d72589b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389197#discussion_r1994305914
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/source-meta-json-schema/package.nix b/pkgs/by-name/so/source-meta-json-schema/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildInputs = [
> +    cmake
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/sourcemeta/jsonschema";
> +    description = "The CLI for working with JSON Schema. Covers formatting, linting, testing, bundling, and more for both local development and CI/CD pipelines ";

```suggestion
    description = "CLI for working with JSON Schema";
```
