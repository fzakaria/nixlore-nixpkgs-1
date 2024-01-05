From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] check-by-name: Refactor to prepare for enforcing `pkgs/by-name`, make `--base` required
Date: Fri, 05 Jan 2024 02:40:03 +0000
Message-ID: <278805.rc1442448380@nixpkgs.nixlore.dev>
In-Reply-To: <278805.rc1442443763@nixpkgs.nixlore.dev>
References: <278805@nixpkgs.nixlore.dev> <278805.rc1442443763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278805#discussion_r1442448380
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/tests/empty-base/pkgs/by-name/README.md b/pkgs/test/nixpkgs-check-by-name/tests/empty-base/pkgs/by-name/README.md

Yeah, just so that git can track that the directory exists. Marginally easier than changing the code to handle a missing directory
