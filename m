From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Thu, 05 Jun 2025 13:40:01 +0000
Message-ID: <407434.c2944400633@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2944400633
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I mentioned in an earlier comment, the deno compile build has problems anyways with reproducibility

It turns out, this only happens for binary builds with `npm:` specifiers. Since this is not the case for every build, I left the binary build in and added a warning to the docs.

Also I created and [issue at deno](https://github.com/denoland/deno/issues/29619)
