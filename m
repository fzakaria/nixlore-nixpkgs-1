From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: 7.52.0 -> 7.54.0; minor improvements
Date: Wed, 14 May 2025 06:21:33 +0000
Message-ID: <406886.rc2088137357@nixpkgs.nixlore.dev>
In-Reply-To: <406886.rc2087777945@nixpkgs.nixlore.dev>
References: <406886@nixpkgs.nixlore.dev> <406886.rc2087777945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406886#discussion_r2088137357
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc-sources.json b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
> @@ -4,7 +4,7 @@
>              "hash": "sha256-yomovlwRmrzsN+dvmUgOM6pzBTH41QuHQXnEJBhQglY=",
>              "owner": "signalapp",
>              "repo": "webrtc",
> -            "rev": "6998a"
> +            "rev": "6998b"

Oh, that's weird. But the updater is correct, these tags point to the same commit https://github.com/signalapp/webrtc/commit/69f1105f47d803e7de0cbd053b23e8cfcc98fc12.
