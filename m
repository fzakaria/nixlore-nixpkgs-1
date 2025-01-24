From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stract: 0-unstable-2024-09-14 -> 0-unstable-2024-12-11
Date: Fri, 24 Jan 2025 08:08:35 +0000
Message-ID: <376162.rc1928292812@nixpkgs.nixlore.dev>
In-Reply-To: <376162.rc1927787222@nixpkgs.nixlore.dev>
References: <376162@nixpkgs.nixlore.dev> <376162.rc1927787222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376162#discussion_r1928292812
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
> @@ -1,36 +1,75 @@
> [...]
> +    rm -rf target/${stdenv.hostPlatform.config}/release/build/
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
>    meta = {
> -    description = "Open source web search engine hosted at stract.com targeted towards tinkerers and developers.";
> +    description = "Open source web search engine targeted towards tinkerers and developers";

That's great, thanks!
