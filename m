From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.7.1 -> 1.8.0, modernize
Date: Sun, 01 Jun 2025 20:38:52 +0000
Message-ID: <412888.c2927861313@nixpkgs.nixlore.dev>
In-Reply-To: <412888@nixpkgs.nixlore.dev>
References: <412888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412888#issuecomment-2927861313
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good spot with the `jq-` prefix, was a result of using `nix-update` without a defined update script - and the motivation for adding an explicit update script that understands and can strip the prefix. Not updating it in the commit message was a blunder, fixed.
