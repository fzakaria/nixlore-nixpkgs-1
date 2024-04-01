From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: Fix vendoring members when a manifest only inherits `lints` from the workspace
Date: Mon, 01 Apr 2024 17:54:22 +0000
Message-ID: <300532.c2030246094@nixpkgs.nixlore.dev>
In-Reply-To: <300532@nixpkgs.nixlore.dev>
References: <300532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300532#issuecomment-2030246094
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just ran into another problem with `replace-workspace-values.py` caused by `tomli_w` library, so I think I'll fix that in this PR
