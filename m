From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai-whisper: fix Darwin build
Date: Tue, 14 May 2024 00:00:56 +0000
Message-ID: <311503.c2109023255@nixpkgs.nixlore.dev>
In-Reply-To: <311503@nixpkgs.nixlore.dev>
References: <311503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311503#issuecomment-2109023255
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311503` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- khoj
- khoj.dist

  4 packages built:

- openai-whisper (python311Packages.openai-whisper)
- openai-whisper.dist (python311Packages.openai-whisper.dist)
- python312Packages.openai-whisper
- python312Packages.openai-whisper.dist
