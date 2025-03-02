From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: Fix vendoring members when a manifest only inherits `lints` from the workspace
Date: Sun, 02 Mar 2025 05:55:54 +0000
Message-ID: <300532.c2692574063@nixpkgs.nixlore.dev>
In-Reply-To: <300532@nixpkgs.nixlore.dev>
References: <300532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300532#issuecomment-2692574063
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.importCargoLock.gitDependencyRevNonWorkspaceNestedCrate` test seems to be broken because of some missing dependencies; this also happens on `staging` so I don't think that's my problem right now.
