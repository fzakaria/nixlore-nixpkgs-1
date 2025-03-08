From: "starlightsys" <starlightsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jotta-cli
Date: Sat, 08 Mar 2025 13:14:13 +0000
Message-ID: <388188.c2708277985@nixpkgs.nixlore.dev>
In-Reply-To: <388188@nixpkgs.nixlore.dev>
References: <388188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388188#issuecomment-2708277985
X-GitHub-Login: starlightsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! Try removing the two `patchelf` calls in the `postFixup` step. I'll update the upstream package ASAP.

I copied the package definition from your PR and it works perfectly.  Thanks a lot 💜
