From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise-ng: drop
Date: Mon, 05 May 2025 08:03:38 +0000
Message-ID: <404303.rc2073010848@nixpkgs.nixlore.dev>
In-Reply-To: <404303.patch.2fff530be13e@nixpkgs.nixlore.dev>
References: <404303@nixpkgs.nixlore.dev> <404303.patch.2fff530be13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404303#discussion_r2073010848
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1000,6 +1000,7 @@ mapAliases {
>    lightstep-tracer-cpp = throw "lightstep-tracer-cpp is deprecated since 2022-08-29; the upstream recommends migration to opentelemetry projects.";
>    lime3ds = throw "lime3ds is deprecated, use 'azahar' instead."; # Added 2025-03-22
>    limesctl = throw "limesctl has been removed because it is insignificant."; # Added 2024-11-25
> +  linenoise-ng = throw "'linenoise-ng' has been removed as the upstream project was archived."; # Added 2025-05-05

```suggestion
  linenoise-ng = throw "'linenoise-ng' has been removed as the upstream project was archived. Consider using 'linenoise' instead."; # Added 2025-05-05
```
For things that have a replacement, listing the replacement in the throw makes sense to notify users.
