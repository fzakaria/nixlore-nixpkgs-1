From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Mon, 22 Dec 2025 10:07:25 +0000
Message-ID: <391600.c3681352413@nixpkgs.nixlore.dev>
In-Reply-To: <391600@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#issuecomment-3681352413
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> Sorry, but I don't see any difference since the last time: you are still removing some options and their descriptions, changing types to less specific ones and the PR is not formatted with `treefmt`. If you want to modernise the module, great, but please start over again.

Hi, Apologies for the late response and thanks for the candid feedback. I understand the concerns regarding regressions and type safety. I have started over to ensure that no existing options or descriptions are lost, and that all types remain as specific as they were in the original module.
