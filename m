From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerbeetle: 0.14.184 -> 0.15.3
Date: Wed, 03 Apr 2024 03:06:07 +0000
Message-ID: <297607.c2033447239@nixpkgs.nixlore.dev>
In-Reply-To: <297607@nixpkgs.nixlore.dev>
References: <297607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297607#issuecomment-2033447239
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @rhodee, thanks! This package initially included `aarch64-darwin`, but early on it failed to build on that platform, and [after some investigation](https://github.com/NixOS/nixpkgs/pull/278460#issuecomment-1900363234) I decided it wasn't worth it for me to try to fix it. I don't have an `aarch64-darwin` system to debug issues locally, so if things break again in the future, it'll be hard to fix the package, so I decided to drop that platform.

Having said that, I'll definitely welcome anyone who wants to help maintain tigerbeetle on `aarch64-darwin`, I just ask that the person be responsive to fix any issues given that currently a new version of tigerbeetle comes out every ~week.
