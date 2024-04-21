From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayosd: unstable-2023-09-26 -> 0-unstable-2024-04-15
Date: Sun, 21 Apr 2024 06:28:23 +0000
Message-ID: <305672.c2067923999@nixpkgs.nixlore.dev>
In-Reply-To: <305672@nixpkgs.nixlore.dev>
References: <305672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305672#issuecomment-2067923999
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The binary should be available globally from the `PATH` environment variable, I would think that in any case you have to place that package as a runtime dependency.

In this case we would usually override the path in the wrapper, but we have already done enough substitutions, so we can just replace it directly.
