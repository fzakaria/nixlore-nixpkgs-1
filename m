From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pretix: compile all languages at build time
Date: Thu, 21 Mar 2024 14:21:31 +0000
Message-ID: <297729.c2012428598@nixpkgs.nixlore.dev>
In-Reply-To: <297729@nixpkgs.nixlore.dev>
References: <297729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297729#issuecomment-2012428598
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's worth to consider up-streaming this patch because the docs state, that (for `languages.enable`[^1]):

> pretix comes with a number of translations. All languages are enabled by default. If you want to limit the languages available in your installation, you can enable a set of languages like this

Since this behavior does not extend to all localisation foo (as discussed in #297708), this could be a bug beyond just nixpkgs.

[^1]: https://docs.pretix.eu/en/latest/admin/config.html#translations
