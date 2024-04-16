From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dns-lexicon: 3.16.1 -> 3.17.0
Date: Tue, 16 Apr 2024 19:24:52 +0000
Message-ID: <298157.r2004443686@nixpkgs.nixlore.dev>
In-Reply-To: <298157@nixpkgs.nixlore.dev>
References: <298157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298157#pullrequestreview-2004443686
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`certbot-dns-ovh`, the sole user of this package, is broken by the update because of failing tests.
The failure is a bit cryptic, so for now, this will be blocked.
I will probably have to ask both upstreams about this issue.
