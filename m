From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] treewide: replace dead & redirect urls with live ones
Date: Thu, 04 Apr 2024 06:23:14 +0000
Message-ID: <298443.rc1550995104@nixpkgs.nixlore.dev>
In-Reply-To: <298443.patch.821d20fef020@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev> <298443.patch.821d20fef020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443#discussion_r1550995104
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/algolia-cli/default.nix b/pkgs/development/tools/algolia-cli/default.nix
> @@ -29,7 +29,7 @@ buildGoModule rec {
>    meta = with lib; {
>      description = "Algolia’s official CLI devtool";
>      mainProgram = "algolia";
> -    homepage = "https://algolia.com/doc/tools/cli/";
> +    homepage = "https://www.algolia.com/doc/tools/cli/get-started/overview/";

```suggestion
    homepage = "https://www.algolia.com/doc/tools/cli/";
```

Same here - less likely to break in the future like this.
