From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gina-vim: rename plugin to fix alias
Date: Thu, 12 Sep 2024 08:32:48 +0000
Message-ID: <341309.c2345623296@nixpkgs.nixlore.dev>
In-Reply-To: <341309@nixpkgs.nixlore.dev>
References: <341309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341309#issuecomment-2345623296
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the update script automatically added it to `deprecated.json` as the GH repo is marked as active.
It will behave the same the next times we will run it.

As the package has already been unavailable in nixpkgs for the past few months, I would argue that we properly deprecate it and eventually add `gin`.
