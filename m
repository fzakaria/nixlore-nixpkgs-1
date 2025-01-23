From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stract: 0-unstable-2024-09-14 -> 0-unstable-2024-12-11
Date: Thu, 23 Jan 2025 22:46:54 +0000
Message-ID: <376162.rc1927787222@nixpkgs.nixlore.dev>
In-Reply-To: <376162.patch.5add3285936d@nixpkgs.nixlore.dev>
References: <376162@nixpkgs.nixlore.dev> <376162.patch.5add3285936d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376162#discussion_r1927787222
X-GitHub-Login: eljamm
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

>  and if the third explained why the change was being made.

I've opted to removing this because I think it makes the description clearer and because this can realistically be hosted anywhere.

What do you think @alyssais? Should it stay the same?
