From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gitbutler: 0.14.7 -> 0.14.13
Date: Sat, 29 Mar 2025 05:08:32 +0000
Message-ID: <392865.c2763104593@nixpkgs.nixlore.dev>
In-Reply-To: <392865@nixpkgs.nixlore.dev>
References: <392865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392865#issuecomment-2763104593
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions of GitButler require Rust 2024, which the current version of rustc in 24.11 doesn't support :(
