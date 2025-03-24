From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.8.2 -> 0.8.3
Date: Mon, 24 Mar 2025 17:12:23 +0000
Message-ID: <392764.rc2010610218@nixpkgs.nixlore.dev>
In-Reply-To: <392764.rc2010579045@nixpkgs.nixlore.dev>
References: <392764@nixpkgs.nixlore.dev> <392764.rc2010579045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392764#discussion_r2010610218
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -48,7 +48,7 @@
>  
>  ### NexusMods.App upgraded {#sec-nixpkgs-release-25.05-incompatibilities-nexusmods-app-upgraded}
>  
> -- `nexusmods-app` has been upgraded from version 0.6.3 to 0.8.2.
> +- `nexusmods-app` has been upgraded from version 0.6.3 to 0.8.3.

based on this:

> When upgrading from version 0.7.0 or newer, it should be safe to upgrade without resetting/uninstalling.

I'd probably just say 0.7.0+ or something.

Really not a big deal, it's just something that's likely to be forgotten anyway, e.g. with an automated update PR.
