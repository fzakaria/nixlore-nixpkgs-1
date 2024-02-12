From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 08:29:42 +0000
Message-ID: <284507.c1938227884@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#issuecomment-1938227884
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this PR, Nixpkgs provides two different branches of logic for nvidia in containers: the runtime wrappers, and dynamic CDI configuration. We're trying to capture this with the same flag, and even more (singularity &c).

This is something temporary. As soon as the last Docker < 25 version is removed from the tree, we can get rid of all the nvidia runtime wrappers.
