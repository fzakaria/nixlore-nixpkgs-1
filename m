From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tinymist: 0.11.13 -> 0.11.14
Date: Sun, 07 Jul 2024 15:35:52 +0000
Message-ID: <325275.c2212487689@nixpkgs.nixlore.dev>
In-Reply-To: <325275@nixpkgs.nixlore.dev>
References: <325275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325275#issuecomment-2212487689
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a big change in that release.

`typst-preview` should be disabled because it has been integrated in this extension: https://github.com/Myriad-Dreamin/tinymist/blob/refs/tags/v0.11.14/editors/vscode/CHANGELOG.md

See the deprecation in the repo: https://github.com/Enter-tainer/typst-preview
