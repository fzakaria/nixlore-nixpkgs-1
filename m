From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] jenkins: 2.479.2 -> 2.479.3
Date: Fri, 31 Jan 2025 12:58:24 +0000
Message-ID: <378256.c2627263056@nixpkgs.nixlore.dev>
In-Reply-To: <378256@nixpkgs.nixlore.dev>
References: <378256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378256#issuecomment-2627263056
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cherry-pick CI check fails because https://github.com/NixOS/nixpkgs/pull/377202 was merged before https://github.com/NixOS/nixpkgs/pull/377332. Dropping this and backporting the original (first) PR instead.
