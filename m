From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyan: ensure reproducible builds by disabling ad-hoc codesigning
Date: Thu, 03 Apr 2025 22:38:10 +0000
Message-ID: <395875.c2777147621@nixpkgs.nixlore.dev>
In-Reply-To: <395875@nixpkgs.nixlore.dev>
References: <395875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395875#issuecomment-2777147621
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ad‐hoc code signing is required for all binaries on Apple Silicon, and is based on a deterministic hash. So I’m wondering how this solves a reproducibility bug, and if the program even still works afterwards?
