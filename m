From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] canarytail-client: add package to nixpkgs
Date: Wed, 16 Oct 2024 00:51:34 +0000
Message-ID: <345820.c2415416895@nixpkgs.nixlore.dev>
In-Reply-To: <345820@nixpkgs.nixlore.dev>
References: <345820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345820#issuecomment-2415416895
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am concerned about packaging software that hasn’t been touched upstream in over a year and that doesn’t build out of the box without patching. If this is effectively an abandoned experiment, do we have confidence that someone else will step in to fix the build if it breaks again in the future? Since this is a security‐sensitive package, what if there are vulnerabilities?
