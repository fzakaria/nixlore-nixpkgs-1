From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Wed, 18 Jun 2025 13:46:26 +0000
Message-ID: <417048.rc2154658399@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2154297225@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2154297225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2154658399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -27,6 +27,8 @@
>  
>  - Added `rewriteURL` attribute to the nixpkgs `config`, to allow for rewriting the URLs downloaded by `fetchurl`.
>  
> +- `joplin-desktop` has been migrated to a from source build. No state migration is necessary. On Darwin, the binary package is still being used for now, until some problems with sandbox-enabled builds are ironed out.
> +

Same thought. If there is no action for users then we can omit it.
