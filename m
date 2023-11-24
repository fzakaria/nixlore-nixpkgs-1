From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Remove more GraalVM references
Date: Fri, 24 Nov 2023 10:18:10 +0000
Message-ID: <269479.r1747687070@nixpkgs.nixlore.dev>
In-Reply-To: <269479@nixpkgs.nixlore.dev>
References: <269479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269479#pullrequestreview-1747687070
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I thought this was less widespread than this.

If this is affecting all binaries the best way to fix is to add it to the `buildGraalvmNativeImage` builder instead.
