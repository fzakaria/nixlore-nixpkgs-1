From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mkdocs-awesome-pages-plugin
Date: Tue, 23 Jul 2024 08:19:38 +0000
Message-ID: <329191.c2244560531@nixpkgs.nixlore.dev>
In-Reply-To: <329191@nixpkgs.nixlore.dev>
References: <329191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329191#issuecomment-2244560531
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello & thanks for the report. Can confirm the package is broken, presumably since the latest python-updates merge but not entirely sure yet. 

Tests were passing fine when the package was added about a month ago. https://github.com/NixOS/nixpkgs/pull/320709
