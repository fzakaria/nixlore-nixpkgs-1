From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose: 3.15.0 -> 3.19.2
Date: Mon, 15 Apr 2024 06:24:19 +0000
Message-ID: <302629.c2055552947@nixpkgs.nixlore.dev>
In-Reply-To: <302629@nixpkgs.nixlore.dev>
References: <302629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302629#issuecomment-2055552947
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Seems like this docker based test was intentionally added in https://github.com/NixOS/nixpkgs/pull/232485, wonder why~ 

Oh I think we just need to add the new test (https://github.com/pressly/goose/pull/493) to the skip check list added in #232485 

Update:
working on a patch for this^
