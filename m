From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] databricks-cli: 0.237 -> 0.243
Date: Fri, 14 Mar 2025 13:31:23 +0000
Message-ID: <388951.rc1995588659@nixpkgs.nixlore.dev>
In-Reply-To: <388951.patch.a1854c77d365@nixpkgs.nixlore.dev>
References: <388951@nixpkgs.nixlore.dev> <388951.patch.a1854c77d365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388951#discussion_r1995588659
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
> @@ -58,6 +64,9 @@ buildGoModule rec {
>      homepage = "https://github.com/databricks/cli";
>      changelog = "https://github.com/databricks/cli/releases/tag/v${version}";
>      license = licenses.databricks;
> -    maintainers = with maintainers; [ kfollesdal ];
> +    maintainers = with maintainers; [
> +      kfollesdal
> +      taranarmo

this should be a separate commit
