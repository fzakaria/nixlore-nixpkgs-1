From: "j-baker" <j-baker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libgit2
Date: Mon, 12 Feb 2024 14:50:01 +0000
Message-ID: <288064.c1938823055@nixpkgs.nixlore.dev>
In-Reply-To: <288064@nixpkgs.nixlore.dev>
References: <288064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288064#issuecomment-1938823055
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep - I noticed this because the latest version of crane doesn't work in all cases: https://github.com/ipetkov/crane cargo-audit can't be built on nixpkgs latest.
