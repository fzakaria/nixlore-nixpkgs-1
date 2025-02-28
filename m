From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-revise: macOS: Skip failing GPG test
Date: Fri, 28 Feb 2025 22:32:05 +0000
Message-ID: <385865.c2691657506@nixpkgs.nixlore.dev>
In-Reply-To: <385865@nixpkgs.nixlore.dev>
References: <385865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385865#issuecomment-2691657506
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried adding `__darwinAllowLocalNetworking = true` via overrideAttrs and it still failed for the same reason.
