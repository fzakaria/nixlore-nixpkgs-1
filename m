From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zitadel: 2.58.3 -> 2.71.1
Date: Wed, 12 Mar 2025 18:44:52 +0000
Message-ID: <388353.c2718794572@nixpkgs.nixlore.dev>
In-Reply-To: <388353@nixpkgs.nixlore.dev>
References: <388353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388353#issuecomment-2718794572
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash mismatch must've happened because someone bumped `buf` between this PR being submitted and the merge happening, since for some reason `buf generate` is version dependent. There was an effort to fix that but it never came to fruition and now the package is about to lose its maintainers 😔
