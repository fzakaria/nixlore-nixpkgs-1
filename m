From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lstr: add DieracDelta as maintainer; slim derivation
Date: Wed, 18 Jun 2025 16:52:00 +0000
Message-ID: <417874.c2985028215@nixpkgs.nixlore.dev>
In-Reply-To: <417874@nixpkgs.nixlore.dev>
References: <417874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417874#issuecomment-2985028215
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All great points. Accepted all suggestions other than `fetchCrate`. I prefer `fetchGitHub` since that's where the development happens and releases come from; I treat crates.io as a downstream source, just like nixpkgs is.
