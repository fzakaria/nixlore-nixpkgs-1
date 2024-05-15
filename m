From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: add discord integration
Date: Wed, 15 May 2024 19:30:14 +0000
Message-ID: <311939.c2113312980@nixpkgs.nixlore.dev>
In-Reply-To: <311939@nixpkgs.nixlore.dev>
References: <311939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311939#issuecomment-2113312980
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this necessary? It seems as though the JAR already includes the RPC stuff as it's included in the upstream repo's gradle deps and I can see the rich presence on Discord without this as well.

https://github.com/ATLauncher/ATLauncher/blob/d0f20021cc755e464ea527a569ff78f6acf42554/gradle/libs.versions.toml#L10

EDIT: I've noticed the issue being mentioned, if this fixes that, this is fine by me. Although it's worth exploring why is this error not reproduceable.
