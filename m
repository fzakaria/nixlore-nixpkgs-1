From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-cmake: add updateScript, 4.1.1 -> 4.2.0
Date: Tue, 13 May 2025 02:41:54 +0000
Message-ID: <404235.r2835129492@nixpkgs.nixlore.dev>
In-Reply-To: <404235@nixpkgs.nixlore.dev>
References: <404235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404235#pullrequestreview-2835129492
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please remove the let in clause, there's no need for it since you have access to finalAttrs.
