From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trunk-ng: 0.17.11 -> 0.17.16
Date: Mon, 12 Feb 2024 20:52:42 +0000
Message-ID: <276488.c1939554499@nixpkgs.nixlore.dev>
In-Reply-To: <276488@nixpkgs.nixlore.dev>
References: <276488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276488#issuecomment-1939554499
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is of course possible. However, a greater concern of this PR is that it does not build on ofborg due to hash mismatch on darwin, which is a regression. I suspect there's a case-sensitivity issue, but I haven't looked into it yet.
