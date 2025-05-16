From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finalmouse-udev-rules: init package
Date: Fri, 16 May 2025 13:50:55 +0000
Message-ID: <404038.rc2093094946@nixpkgs.nixlore.dev>
In-Reply-To: <404038.rc2092750817@nixpkgs.nixlore.dev>
References: <404038@nixpkgs.nixlore.dev> <404038.rc2092750817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404038#discussion_r2093094946
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "finalmouse-udev-rules";
> +  version = "0-unstable-2025-05-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "teamfinalmouse";
> +    repo = "xpanel-linux-permissions";
> +    rev = "60c4ed794bd946e467559cc572cf25bb99bf04b6";
> +    hash = "sha256-E43jZwAgkfwbyylmemD+1n+ykDdv1q8TSp4vptUFteE=";

It's very probably that you had the a cached version build with that hash that was automatically reused, failing silently
This does happens time to time :sweat_smile:
