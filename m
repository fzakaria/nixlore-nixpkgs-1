From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ja2-stracciatella: refactor
Date: Sun, 26 Jan 2025 19:32:13 +0000
Message-ID: <353027.r2574381362@nixpkgs.nixlore.dev>
In-Reply-To: <353027@nixpkgs.nixlore.dev>
References: <353027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353027#pullrequestreview-2574381362
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks like a good direction, but it's a bit difficult to review. Could you split it into more commits? For example, the vendored SDL patch doesn't really feel like it's part of a refactor — it's a functional change.
