From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Mon, 24 Jun 2024 20:16:52 +0000
Message-ID: <271597.c2187330386@nixpkgs.nixlore.dev>
In-Reply-To: <271597@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#issuecomment-2187330386
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> isn't this a regression?

No, a conscious decision to adopt the PEP518/621 lingo in the Python-specific builders.
