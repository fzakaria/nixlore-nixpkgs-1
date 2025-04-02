From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Wed, 02 Apr 2025 14:12:12 +0000
Message-ID: <391520.c2772698475@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-2772698475
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some of the things marked broken make me sad, but maybe it'll get some interest in fixing / tweaking them to work properly.

Hi, I think that some of the grammar are broken due to the upgrade to the latest tree-sitter major version (24 -> 25). Most of them are not ready yet.

Some broken grammars are because the update script takes the latest tag release from GitHub. Some grammars are up-to-date, but didn't release for a while.
