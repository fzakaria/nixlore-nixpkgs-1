From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Thu, 09 Jan 2025 22:54:46 +0000
Message-ID: <368124.rc1909559960@nixpkgs.nixlore.dev>
In-Reply-To: <368124.patch.438a86097ab7@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev> <368124.patch.438a86097ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1909559960
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upcloud-cli/package.nix b/pkgs/by-name/up/upcloud-cli/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/UpCloudLtd/upcloud-cli/blob/refs/tags/v${version}/CHANGELOG.md";
> +    description = "Command-line tool for managing UpCloud services";
> +    homepage = "https://github.com/UpCloudLtd/upcloud-cli";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ lu1a ];
> +  };

```suggestion
    maintainers = with lib.maintainers; [ lu1a ];
    mainProgram = "????";
  };
```
