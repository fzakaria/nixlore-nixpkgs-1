From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sun, 15 Sep 2024 15:16:50 +0000
Message-ID: <340663.rc1760074975@nixpkgs.nixlore.dev>
In-Reply-To: <340663.rc1759722787@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev> <340663.rc1759722787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1760074975
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
> @@ -0,0 +1,425 @@
> +#!/usr/bin/env bb

... or maybe once the script has a use case and is stable. But I think there may be better ways to set the interpreter, e.b. by running it through fixup phase ...
