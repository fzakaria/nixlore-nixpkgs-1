From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.8.3 -> 0.9.2
Date: Mon, 07 Apr 2025 13:57:06 +0000
Message-ID: <396821.rc2031310302@nixpkgs.nixlore.dev>
In-Reply-To: <396821.rc2031258657@nixpkgs.nixlore.dev>
References: <396821@nixpkgs.nixlore.dev> <396821.rc2031258657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396821#discussion_r2031310302
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -328,7 +328,7 @@
>  
>  ### NexusMods.App upgraded {#sec-nixpkgs-release-25.05-incompatibilities-nexusmods-app-upgraded}
>  
> -- `nexusmods-app` has been upgraded from version 0.6.3 to 0.8.3.
> +- `nexusmods-app` has been upgraded from version 0.6.3 to 0.9.2.

Maybe in hindsight, but at this point 25.05 will be branched off in a matter of weeks.

I'd anticipate there only being a handful of releases in that timeframe, and I'm happy to take on the maintenance burden myself of remembering to bump the release note.

Personally, it feels nice to have the actual version that made it into the nixpkgs release, if we're noting that the package was updated. IIRC other packages that have backwards incompatibilities tend to specify which version _they_ were bumped to.

Alternatively, we could have a less specific version for now, and then PR the release notes once we know which version will land in 25.05? But this late into the release cycle I don't see much benefit to that approach.
