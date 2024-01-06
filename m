From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openexr 3
Date: Sat, 06 Jan 2024 23:45:14 +0000
Message-ID: <279061.c1879879530@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061#issuecomment-1879879530
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we want to remove openexr v2? It is actively maintained and developed software.
"Making sure that things build" is a pretty low bar to pass, and a lot of the applications on this list are quite complicated and interact with openexr in complicated ways.

If a specific package, like darktable, says it is compatible with openexr3, then great, we should move to it, but changing every package that depends on openexr to v3 carte blance without checking the dependencies of each package explicitly seems like a mistake.
