From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: support building shared libraries
Date: Thu, 06 Feb 2025 09:39:11 +0000
Message-ID: <379710.c2639295630@nixpkgs.nixlore.dev>
In-Reply-To: <379710@nixpkgs.nixlore.dev>
References: <379710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379710#issuecomment-2639295630
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem comes from the use of `go install` in the `buildPhase`

Ah true, forgot that we are actually using install in the build phase. Not sure how easy we can fix this with the current builder design.
