From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Fri, 01 Nov 2024 17:45:24 +0000
Message-ID: <342570.c2452310982@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-2452310982
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about, as a minimum, we set the [machine-readable copyright information](https://dep-team.pages.debian.net/deps/dep5/) licenses information to `$outputDoc/copyright`, and have a `common-licenses` packages that can be symlinked to?
