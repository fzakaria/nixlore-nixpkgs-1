From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json2ts: init at v15.0.2
Date: Mon, 02 Sep 2024 19:20:10 +0000
Message-ID: <339040.rc1741211819@nixpkgs.nixlore.dev>
In-Reply-To: <339040.patch.1a4a2e7757c6@nixpkgs.nixlore.dev>
References: <339040@nixpkgs.nixlore.dev> <339040.patch.1a4a2e7757c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339040#discussion_r1741211819
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2ts/package.nix b/pkgs/by-name/js/json2ts/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-ldAFfw3E0A0lIJyDSsshgPRPR7OmV/FncPsDhC3waT8=";
> +  };
> +  npmDepsHash = "sha256-kLKau4SBxI9bMAd7X8/FQfCza2sYl/+0bg2LQcOQIJo=";
> +
> +  meta = with lib; {
> +    mainProgram = "json2ts";
> +    description = "Compile JSON Schema to TypeScript type declarations";
> +    github = "https://github.com/bcherny/json-schema-to-typescript";

```suggestion
    homepage = "https://github.com/bcherny/json-schema-to-typescript";
```
