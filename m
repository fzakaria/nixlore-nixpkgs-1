From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: init at 3.1.0
Date: Mon, 04 Nov 2024 21:38:16 +0000
Message-ID: <345810.rc1828423631@nixpkgs.nixlore.dev>
In-Reply-To: <345810.patch.483eb12ac9a3@nixpkgs.nixlore.dev>
References: <345810@nixpkgs.nixlore.dev> <345810.patch.483eb12ac9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345810#discussion_r1828423631
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      --fish <($out/bin/snow --show-completion fish) \
> +      --zsh <($out/bin/snow --show-completion zsh)
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/snowflakedb/snowflake-cli/blob/main/RELEASE-NOTES.md";
> +    homepage = "https://docs.snowflake.com/en/developer-guide/snowflake-cli-v2/index";
> +    description = "Command-line tool explicitly designed for developer-centric workloads in addition to SQL operations.";

```suggestion
    description = "Command-line tool explicitly designed for developer-centric workloads in addition to SQL operations";
```
