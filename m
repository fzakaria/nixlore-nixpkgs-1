From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 18:37:17 +0000
Message-ID: <347194.c2440131043@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2440131043
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (`grep -r 'Phases+=' pkgs` still shows me ~8 more on your branch)

Oops! My bad.

> I see that doing the same for the last remaining `*Phases` here makes sense. But in that case, this should be a commit doing all of the remaining ones together? (`grep -r 'Phases+=' pkgs` still shows me ~8 more on your branch)

I'll gather them into the same commit.

Update: Applied.
