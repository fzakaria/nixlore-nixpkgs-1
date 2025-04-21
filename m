From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-command-community-project: init at 6.2.2
Date: Mon, 21 Apr 2025 01:39:05 +0000
Message-ID: <400403.rc2051864047@nixpkgs.nixlore.dev>
In-Reply-To: <400403.patch.617b982c46a1@nixpkgs.nixlore.dev>
References: <400403@nixpkgs.nixlore.dev> <400403.patch.617b982c46a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400403#discussion_r2051864047
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-command-community-project/package.nix b/pkgs/by-name/co/cortex-command-community-project/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  meta = {
> +    description = "Cortex Command Community Project Source";
> +    longDescription = ''
> +      The Cortex Command Community Project is Free/Libre and Open Source under GNU AGPL v3.
> +      This is a community-driven effort to continue the development of Cortex Command.
> +    '';
> +    homepage = "https://cortex-command-community.github.io/";
> +    changelog = "https://github.com/cortex-command-community/Cortex-Command-Community-Project/releases";

```suggestion
    changelog = "https://github.com/cortex-command-community/Cortex-Command-Community-Project/blob/v${version}/CHANGELOG.md";
```
Seems like upstream points people to their `CHANGELOG.md` file for the full changelog.
