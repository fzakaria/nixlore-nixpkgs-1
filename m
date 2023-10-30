From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: make 1.15 default and pin existing pkgs to 1.14
Date: Mon, 30 Oct 2023 16:34:47 +0000
Message-ID: <264236.c1785597892@nixpkgs.nixlore.dev>
In-Reply-To: <264236@nixpkgs.nixlore.dev>
References: <264236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264236#issuecomment-1785597892
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Here's the feature to bump Elixir to 1.15.

I believe it's correct because, trying to build the apps just fetches them from the cache, so the inputs should be unchanged.  That said, it's not really testable because basically all the affected apps either have broken tests or no tests at all.
