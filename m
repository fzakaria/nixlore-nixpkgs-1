From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mpiCheckPhaseHook: disable openmpi's ssh plugin
Date: Sat, 26 Oct 2024 19:26:16 +0000
Message-ID: <351473.r2397341682@nixpkgs.nixlore.dev>
In-Reply-To: <351473@nixpkgs.nixlore.dev>
References: <351473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351473#pullrequestreview-2397341682
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good, but in principal `checkInputs` in commit messages should be `nativeCheckInputs` :). Not a blocker of course.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
