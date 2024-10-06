From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Sun, 06 Oct 2024 10:22:15 +0000
Message-ID: <325824.c2395382343@nixpkgs.nixlore.dev>
In-Reply-To: <325824@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#issuecomment-2395382343
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar `ente-web`, `ente-server` and other ente stuff use the same `src` (apart from the sparse checkout difference). Would it be possible to unify the src or version so the packages are always in sync?

Since they both use the same Git revision, then yes. But you'd have to not use the `sparseCheckout` argument, or perhaps put there both the values `"server"` and `"web"`. I am not experienced with that too, so you'd have to verify my anticipation.
