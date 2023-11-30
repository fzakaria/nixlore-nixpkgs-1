From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Avoid allocating intermediate attrset when parsing skeleton list
Date: Thu, 30 Nov 2023 09:37:15 +0000
Message-ID: <269559.r1757022111@nixpkgs.nixlore.dev>
In-Reply-To: <269559@nixpkgs.nixlore.dev>
References: <269559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269559#pullrequestreview-1757022111
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since this is just cleanup, could it please wait for

- https://github.com/NixOS/nixpkgs/pull/235230

to merge first?  That PR contains the test suite for the code that's being modified here -- right now we have no test coverage for it at all.
