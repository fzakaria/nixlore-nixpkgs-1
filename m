From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/89] srcOnly: some readability improvements
Date: Sat, 28 Sep 2024 19:45:43 +0000
Message-ID: <344699.r2335404459@nixpkgs.nixlore.dev>
In-Reply-To: <344699@nixpkgs.nixlore.dev>
References: <344699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344699#pullrequestreview-2335404459
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

One regression. I'm not blocking on the doc update -- it's just nice to do if you're paying the function some attention.

It's not mentioned in your PR headmatter, but the switch from `stdenv` to `stdenvNoCC` is quite nice.
