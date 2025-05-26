From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Mon, 26 May 2025 05:48:13 +0000
Message-ID: <409851.c2908607178@nixpkgs.nixlore.dev>
In-Reply-To: <409851@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#issuecomment-2908607178
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK now it is consistent, but we have another problem, which is that there is not supposed to be just a single *next* stage. We want as few things to be "target" sensitive" as possible: so it doesn't really make sense to choose `cc` in the previous stage.

We do in fact want to choose it in the next stage, but not have it be part of that stage.
