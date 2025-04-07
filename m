From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.8.3 -> 0.9.2
Date: Mon, 07 Apr 2025 13:34:44 +0000
Message-ID: <396821.rc2031258657@nixpkgs.nixlore.dev>
In-Reply-To: <396821.patch.c86da4e49134@nixpkgs.nixlore.dev>
References: <396821@nixpkgs.nixlore.dev> <396821.patch.c86da4e49134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396821#discussion_r2031258657
X-GitHub-Login: corngood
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

I still think we should make this `>= 0.7.0` so we don't have to keep changing it manually.
