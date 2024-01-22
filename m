From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] babashka: 1.3.186 -> 1.3.188, buildGraalNativeImage: remove NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION
Date: Mon, 22 Jan 2024 15:23:15 +0000
Message-ID: <282901.c1904234673@nixpkgs.nixlore.dev>
In-Reply-To: <282901@nixpkgs.nixlore.dev>
References: <282901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282901#issuecomment-1904234673
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could probably do something like overrideArgs to just disable NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION in buildNativeImage used for babashka, but that also seems very hacky.

This will not solve the issue since `babashka` will fail to build in darwin.
