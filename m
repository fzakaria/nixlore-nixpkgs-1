From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.chromadb (flaky test: test_multimodal)
Date: Tue, 17 Jun 2025 06:49:48 +0000
Message-ID: <417287.c2979148779@nixpkgs.nixlore.dev>
In-Reply-To: <417287@nixpkgs.nixlore.dev>
References: <417287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417287#issuecomment-2979148779
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra did not reproduce the issue `===== 129 passed, 16 skipped, 1 xfailed, 840 warnings in 202.74s (0:03:22) =====`.

Perhaps try `--option cores 2` (Hydra's concurrency configuration).
