From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.slack-sdk: 3.34.0 -> 3.35.0
Date: Mon, 23 Jun 2025 05:13:17 +0000
Message-ID: <392028.rc2160730918@nixpkgs.nixlore.dev>
In-Reply-To: <392028.patch.db06e5704838@nixpkgs.nixlore.dev>
References: <392028@nixpkgs.nixlore.dev> <392028.patch.db06e5704838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392028#discussion_r2160730918
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
> @@ -14,30 +15,27 @@
>    sqlalchemy,
>    websocket-client,
>    websockets,
> +  writableTmpDirAsHomeHook,

This isn't used.
