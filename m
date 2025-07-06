From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] [python312Packages.]onnxruntime: 1.21.0 -> 1.22.0
Date: Sun, 06 Jul 2025 19:16:53 +0000
Message-ID: <421711.c3042349244@nixpkgs.nixlore.dev>
In-Reply-To: <421711@nixpkgs.nixlore.dev>
References: <421711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421711#issuecomment-3042349244
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining failures:
- `python313Packages.librosa`
- `python313Packages.pymatting`

which I can both reproduced from `release-25.05`. So it seems that this backport is not bringing any regression.
