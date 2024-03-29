From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Fri, 29 Mar 2024 23:03:59 +0000
Message-ID: <299986.c2027808836@nixpkgs.nixlore.dev>
In-Reply-To: <299986@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#issuecomment-2027808836
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks as though this is just a string replacement of `/*` with `/**`.

remember, documentation that is only relevant to nixpkgs contributors does not belong in the manual.

and commented out code defiantly does not belong in the manual.
