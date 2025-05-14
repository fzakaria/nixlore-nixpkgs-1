From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: 4.9.1 -> 4.10.1
Date: Wed, 14 May 2025 10:12:53 +0000
Message-ID: <406880.rc2088587801@nixpkgs.nixlore.dev>
In-Reply-To: <406880.patch.f942ce9731fc@nixpkgs.nixlore.dev>
References: <406880@nixpkgs.nixlore.dev> <406880.patch.f942ce9731fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406880#discussion_r2088587801
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -79,20 +79,28 @@
> [...]
>    postPatch = ''
>      echo "jvm.toolchain.version=21" >> local.properties
> +    echo "ani.dandanplay.app.id=2qkvdr35cy" >> local.properties
> +    echo "ani.dandanplay.app.secret=WspqhGkCD4DQbIUiXTPprrGmpn3YHFeX" >> local.properties
> +    echo "ani.sentry.dsn=https://e548a2f9a8d7dbf1785da0b1a90e1595@o4508788947615744.ingest.us.sentry.io/4508788953448448" >> local.properties
> +    echo "ani.analytics.server=https://us.i.posthog.com" >> local.properties
> +    echo "ani.analytics.key=phc_7uXkMsKVXfFP9ERNbTT5lAHjVLYAskiRiakjxLROrHw" >> local.properties
> +    echo "kotlin.native.ignoreDisabledTargets=true" >> local.properties

You have to comment here about where those are coming from
