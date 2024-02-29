From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiveopteryx: remove
Date: Thu, 29 Feb 2024 11:49:32 +0000
Message-ID: <270449.r1908666849@nixpkgs.nixlore.dev>
In-Reply-To: <270449@nixpkgs.nixlore.dev>
References: <270449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270449#pullrequestreview-1908666849
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Dropping is probably fine, I don't see anything reported from users of this package. But a `throw` alias should be added when removing; see https://github.com/NixOS/nixpkgs/pull/292181/files for an example.
