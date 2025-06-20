From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podget: init at 1.0.0
Date: Fri, 20 Jun 2025 23:28:30 +0000
Message-ID: <418219.c2993097886@nixpkgs.nixlore.dev>
In-Reply-To: <418219@nixpkgs.nixlore.dev>
References: <418219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418219#issuecomment-2993097886
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you elaborate why `writeShellAplication` should not be used

Because the same can be done with `makeWrapper` without needing two derivations.
`writeShellAplication` is used when the source code for the shell script is also in Nixpkgs.
